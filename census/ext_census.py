#!/usr/bin/env python3
"""Census of a Pd external library for the externals runtime: which of its classes the externals runtime set admits, which it refuses,
and why. The selection rule (docs/DESIGN-externals.md section 1.8, docs/EXTERNALS.md):

1. Population: the compiled classes of the library that the inventory records as unknown to pdlang.
2. Each class's source file, plus the library's `shared/` C files it links, is compiled against Pd's own `m_pd.h` with the
   host `cc`; `nm -u` lists the Pd API and the libc / libm symbols the object needs (`coverage`).
3. A class is admitted when none of its undefined symbols is in a refusal category (CATEGORIES) and every Pd API symbol is
   in the runtime set (EXTRT); otherwise it is refused, with the first matching category and symbol as its cause (`rule`).

The real census runs on the host (it needs Pd's source tree and the library checkout, which the CI image does not mount):

    python3 -I census/ext_census.py coverage PDSRC LIBROOT OUTDIR      # writes OUTDIR/cov_files.tsv
    python3 -I census/ext_census.py rule INVENTORY OUTDIR/cov_files.tsv LIBROOT [--list]
    python3 -I census/ext_census.py tiers INVENTORY OUTDIR/cov_files.tsv LIBROOT [--list]
    python3 -I census/ext_census.py table INVENTORY OUTDIR/cov_files.tsv LIBROOT [NM_FIVE]
    python3 -I census/ext_census.py result INVENTORY OUTDIR/cov_files.tsv LIBROOT [-o TSV]   # the per-class table
    python3 -I census/ext_census.py check PDSRC LIBROOT                 # recompute, diff against the committed table
    python3 -I census/ext_census.py inventory FULL_INVENTORY [-o TSV]   # keep the header and the library's rows
    python3 -I census/ext_census.py doc [--check] [-o MD]               # docs/EXTERNALS.md from the committed table

`doc` and `result` print to stdout without `-o`. Exit 1 when `check` or `doc --check` finds a difference.
The per-class table's diagnostic for a refused class is `diagnostic()`; no compiler file reads it yet."""
import argparse
import collections
import difflib
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
TESTDATA = os.path.join(HERE, "testdata")
INVENTORY = os.path.join(TESTDATA, "library-objects-cyclone.tsv")
NM_FIVE = os.path.join(TESTDATA, "nm_five.txt")
DOC = os.path.join(ROOT, "docs", "EXTERNALS.md")
LIBRARY = "cyclone"
RESULT_HEADER = ["class", "source file", "outcome", "first cause symbol", "kind"]

# The Pd API the runtime implements (real behaviour or a stub); every other Pd-declared symbol is a refusal cause.
EXTRT = set("""class_new gensym pd_new pd_free outlet_new outlet_free outlet_float outlet_bang outlet_list outlet_symbol
outlet_anything inlet_new floatinlet_new symbolinlet_new signalinlet_new inlet_free class_addmethod class_doaddfloat
class_addbang class_addlist class_addanything class_addsymbol class_domainsignalin nullfn getbytes getzbytes freebytes
resizebytes atom_getfloat atom_getfloatarg atom_getsymbol atom_getsymbolarg atom_getint atom_getintarg pd_error post bug
pd_float pd_bang pd_symbol pd_list pd_anything dsp_add dsp_add_zero sys_getsr sys_getblksize clock_new clock_free
clock_delay clock_unset clock_getlogicaltime clock_gettimesince signal_setmultiout startpost endpost ilog2
class_sethelpsymbol class_setsavefn class_setpropertiesfn class_getname canvas_getcurrent canvas_update_dsp canvas_dirty
outlet_getsymbol s_float s_signal s_ s_list s_bang s_anything s_symbol pd_maininstance""".split())
# Runtime functions that only accept the call (the others do the work).
STUBS = {"class_sethelpsymbol", "class_setsavefn", "class_setpropertiesfn", "canvas_getcurrent", "canvas_update_dsp",
         "canvas_dirty", "pd_maininstance"}

# Runtime tiers: tier 1 is the API the first five classes need, tier 2 adds the message surface, tier 3 is the whole set.
TIER_1 = set("""class_new class_addmethod class_addbang class_addlist class_domainsignalin pd_new gensym nullfn inlet_new
outlet_new outlet_float dsp_add clock_new clock_free clock_delay sys_getsr signal_setmultiout atom_getfloatarg getbytes
freebytes resizebytes post s_float s_signal pd_compatibilitylevel""".split())
TIER_2 = TIER_1 | set("""pd_free outlet_bang outlet_list outlet_symbol outlet_anything outlet_free inlet_free floatinlet_new
symbolinlet_new signalinlet_new class_doaddfloat class_addsymbol class_addanything atom_getfloat atom_getsymbol
atom_getsymbolarg atom_getint atom_getintarg pd_error bug s_ s_list s_bang s_anything s_symbol""".split())

# The tier-1 classes that have a descriptor and a vendored source (externals/descriptors, externals/src/cyclone), and the ones
# that have none with the reason. Together they are the tier's whole class list; census/test_ext_census.py checks that, and
# tests/tools/test_ext_descgen.py that the descriptors exist.
TIER1_DESCRIBED = ["atodb~", "avg~", "click~", "dbtoa~", "delta~", "peakamp~", "phasewrap~", "rampsmooth~", "slide~", "trunc~",
                   "zerox~"]
NOT_DESCRIBED = [
    ("spike~", "it creates a clock (`clock_new`, `clock_delay`, `clock_free`), and a clock is outside tier 1"),
]

# The second batch: admitted classes outside tier 1 that have a descriptor, group (a) before group (b), smallest source first
# (`batch_group` computes the group from the descriptor; census/test_ext_census.py checks the order).
# Group (a): every let is a signal, no clock, no allocation, no method but `dsp`; group (b): a signal inlet with float / list
# control inlets or messages, no clock, no allocation.
SECOND_BATCH = ["mstosamps~", "sampstoms~", "change~", "count~"]

# The third batch: the same order. Every class of it builds a second signal-or-float inlet with `inlet_new` and calls `pd_float`
# on it (`inlet_pd_float`). The runtime treats that call as the inlet receiving the float and keeps it, and the descriptor records
# it as its `inlet_scalars` line.
THIRD_BATCH = ["rdiv~", "maximum~", "minimum~", "Pow~", "downsamp~", "rminus~", "modulo~", "degrade~", "thresh~", "Clip~"]

# The fourth batch: the remaining admitted audio classes with no clock and no allocation, all group (b) (each has a message of its
# own beside the signal inlets: `clear`, `range`, `classic`, `float`, ...), in the same order (smallest source first). Each gives its
# signal-or-float inlets their first values with `pd_float` like the third batch's.
FOURTH_BATCH = ["overdrive~", "phaseshift~", "deltaclip~", "lores~", "reson~", "round~", "onepole~", "triangle~", "cross~",
                "trapezoid~", "scale~", "svf~", "pong~"]

# The fifth batch: the first admitted control classes (no signal let), smallest source first. Each takes `bang` and `float` (`mean`
# also `list` and `clear`), has no clock, no allocation, no symbol or `anything` method, and sends floats from outlets of the
# `float` type. `poltocar`, `cartopol` and `mean` send one message from each of two outlets per call; the others send one.
FIFTH_BATCH = ["atanh", "asinh", "rminus", "acosh", "rdiv", "acos", "asin", "cosh", "sinh", "poltocar", "cartopol", "mean"]

# The sixth batch: the next admitted control classes, the three the fifth batch's size cap left (`linedrive`, `maximum`, `minimum`)
# and then smallest source first. Each takes `bang` and / or `float` (`maximum` and `minimum` also `list`; `linedrive` and `split`
# `float` only), has no clock, no allocation, no symbol or `anything` method and a constant-size constructor, and sends floats
# (`linedrive` one list) from outlets of the `float` (`list`) type. `accum`, `peak` and `trough` also take `ft1` (`accum` `ft2`
# and `set`) messages, `flush` and `midiflush` `clear`. `xbendout`, `xbendout2` and `xnoteout` send three floats from their one
# outlet, `flush` and `midiflush` as many as the notes they hold: the descriptors' `sends` lines (`messages_per_call`) say so.
SIXTH_BATCH = ["linedrive", "maximum", "minimum", "split", "xbendout", "xbendout2", "xnoteout", "peak", "trough", "accum", "flush",
               "midiflush"]

# The seventh batch: the control class `scale`, which the operator's patch sets use (not the audio `scale~`). It has a `bang` and a
# `list` method, five `floatinlet_new` right inlets set by up to five creation floats, a `classic` message, and one untyped outlet
# that sends as many atoms as the list it scaled (a float or a bang: one). Its descriptor records the outlet as `c:list1`: what the
# queue lowers is the path a float or a bang takes.
SEVENTH_BATCH = ["scale"]

# The eighth batch: the admitted control classes left once every admitted control source file was read (the sixth batch's size cap
# is gone: `LEFT_OUT_CONTROL_EIGHTH` names each class of a file read that has no descriptor, with the measured reason). `listfunnel`
# has a `float`, a `symbol`, a `list` and an `anything` method that send two-atom lists `[index value]` from its one `list`
# outlet, and an `offset` message; `midiformat` has a `list` method and five inlets of its own (`lst1`, `lst2`, `ft3`, `ft4`,
# `ft5`) that send a MIDI message of two or three bytes as floats from its one outlet, and a float inlet for the channel.
EIGHTH_BATCH = ["listfunnel", "midiformat"]
# How `listfunnel` lowers: the name atoms its descriptor admits (`symatoms symbol=0 list=* anything=*`) and the lists that send
# them on (`outshapes 0=list:f2,list:f1+s1`), which pdlang builds as one arm of the outlet per name of the box.
LISTFUNNEL_LOWERED = (
    ", a name at any atom of a list or an `anything` message (its `symatoms` line's `list=*` and `anything=*`, format 18) "
    "sent on as a constant: pdlang builds the outlet's `list:f1+s1` shape as one arm per name the box is created with or "
    "given, and refuses a run-time name and a message into the box for which the outlet would need more than 64 arms")
# The ninth batch: the two control classes the eighth left out for their proxy inlets, described once the runtime forwards an
# `inlet_new` to an object the instance owns (pdlang's docs/DESIGN-externals.md 2.2, the descriptor's `proxy_inlets`). `onebang`
# has a `bang` and `float`, `symbol`, `list` and `anything` methods that pass one bang when it is open (from the left outlet,
# closing it) or else from the right outlet, `bang1` and `stop` (no arguments) that open and close it, and a right inlet whose
# proxy class has only an `anything` method, which opens it. Every inlet of `pak`, the left one too, is a `pak-inlet` proxy
# whose `bang`, `float`, `symbol`, `list` and `anything` methods store into the list and send it from the one `list` outlet;
# with no creation argument its two atoms are integers (a float is truncated).
NINTH_BATCH = ["onebang", "pak"]
# The tenth batch: the table readers, admitted with the table calls of TABLE_CALLS (the manifest's `tables` lines). `index~`,
# `lookup~`, `buffir~` and `wave~` find their table through the shared `cybuf.c`, `cycle~` by its own calls; `index~` is lowered
# with its right inlet refused (INDEX_WHY).
TENTH_BATCH = ["index~", "lookup~", "buffir~", "wave~", "cycle~"]
INDEX_WHY = (
    "a float into its right inlet (`ft1`) picks channel `<k>` of its table, `<k-1>-<name>`, at run time, a table the module "
    "did not register, so pdlang refuses a message into a control inlet past the first of a `tables` class; a message into its "
    "main inlet is refused too, as its float method is not lowered. Its creation float is no table channel: the constructor "
    "hands `cybuf.c` its single-channel flag, 1, where the channel was meant to go, so `index~ t 2` reads `t` (or `0-t`), as "
    "every class here does; with no name it reads no table and outputs zeros, as in Pd")
DESCRIBED = sorted(TIER1_DESCRIBED + SECOND_BATCH + THIRD_BATCH + FOURTH_BATCH + FIFTH_BATCH + SIXTH_BATCH + SEVENTH_BATCH
                   + EIGHTH_BATCH + NINTH_BATCH + TENTH_BATCH)
# The described classes that are Pd's own `extra` library (not cyclone's, so not in the table): the first five classes minus the
# two cyclone ones among them (`avg~`, `peakamp~`, which TIER1_DESCRIBED lists).
PD_EXTRA_DESCRIBED = ["bob~", "choice", "lrshift~"]

# Classes the batches considered and left out, each with the measured reason. A reason is shared by the classes that name it.
R_CLOCK = "it creates a clock (`clock_new`), and a clock is outside the signal seam"
R_GROW = ("it links the shared `grow.c`, which allocates (`getbytes` / `resizebytes`) in the constructor and in `dsp` when the "
          "block size exceeds 512, so the heap a descriptor records depends on the block size (the generator probes one)")
LEFT_OUT = [
    ("train~", R_CLOCK),
    ("Line~", R_CLOCK), ("Snapshot~", R_CLOCK), ("curve~", R_CLOCK), ("edge~", R_CLOCK),
    ("framedelta~", R_GROW), ("frameaccum~", R_GROW),
    ("bitshift~", "its shared `magicbit.h` includes Pd's internal `m_imp.h`, which the runtime's headers do not hold, so it does not "
                  "compile against them"),
]
# The control classes the fifth batch considered and did not describe, each with the reason. The generator can describe all but
# `tanh` (its header is not vendored): the reasons are the control seam's limits (a bang outlet, an allocation made while the
# object runs).
LEFT_OUT_CONTROL = [
    ("tanh", "its source includes `else_alloca.h`, a header of the `else` library's `shared/` directory that is not vendored, so it "
             "does not compile against the vendored headers; its list method also builds the output list in stack memory (`ALLOCA`) "
             "and its outlet has no type (`outlet_new(..., 0)`)"),
    ("togedge", "it sends `bang` from both outlets, and the control seam calls only classes that send floats or lists"),
    ("atodb", "its constructor allocates (`getbytes`) and its list method reallocates (`t_resizebytes`) the output list for each "
              "longer input, so the heap it needs depends on the messages; its outlet has no type and sends floats and lists"),
    ("histo", "its constructor allocates the count array (`getbytes`, `heap_ctor` 512 for the default size, dependent on the creation "
              "argument) and it builds a `ft1` inlet with `inlet_new`"),
]
# The control classes the sixth batch considered and did not describe, each with the reason, smallest source (in lines) first. Every
# admitted control source file of at most as many lines as `midiflush.c` (the twelfth class taken) is read: each class of such a file
# is in the fifth batch, the sixth, or one of the two left-out lists (`census/test_ext_census.py` checks that); the larger files
# are read in `LEFT_OUT_CONTROL_EIGHTH`.
LEFT_OUT_CONTROL_SIXTH = [
    ("next", "it has an `anything` method, reads the logical time (`clock_getlogicaltime`) and sends `bang` from both outlets"),
    ("bangbang", "it has an `anything` method, its outlets send `bang`, and its constructor allocates (`getbytes`) the outlet array "
                 "for more than two outlets, a number the creation float gives"),
    ("offer", "it stores its values in the shared `hammertree` (`control/tree.h`, not vendored), which allocates a node (`getbytes`) "
              "for each value stored, so the heap it needs depends on the messages"),
    ("dbtoa", "its constructor allocates (`getbytes`) and its list method reallocates (`t_resizebytes`) the output list for each "
              "longer input, so the heap it needs depends on the messages; its outlet has no type and sends floats and lists"),
    ("xbendin", "the generator describes it, but its number of outlets depends on the creation float (`variadic table`: two outlets "
                "for 0, one otherwise), a let shape not described here yet (`control/ext.rs` lowers a `variadic table` "
                "class only at the rows of its `inlets` / `outlets` lines' lets)"),
    ("anal", "its constructor allocates the transition table (`getbytes`, the square of the creation float, so `heap_ctor` depends on "
             "the creation argument) and its outlet sends a three-float list"),
    ("xbendin2", "its number of outlets depends on the creation float (three outlets for 0, two otherwise), a `variadic table` "
                 "not described here yet (`control/ext.rs` lowers such a class only at the rows of its `inlets` / "
                 "`outlets` lines' lets)"),
    ("xnotein", "the generator describes it, but its number of outlets depends on the creation float (`variadic table`: four outlets "
                "for 0, three otherwise), a let shape not described here yet (`control/ext.rs` lowers a `variadic table` "
                "class only at the rows of its `inlets` / `outlets` lines' lets)"),
]
# The control classes the eighth batch considered and did not describe, each with the reason (measured by `ext_descgen.py`'s
# bring-your-own path on the host source, or read in the source), smallest source (in lines) first, the class that has the file's
# name (`Clip` for `clip.c`; the capitalised aliases `Decode`, `Uzi`, `Bucket` and `Borax`, and the proxy classes
# `_funnel_proxy`, `_counter_proxy` and `_substitute_proxy`, are classes of the same files). With the sixth batch's list and the
# ninth batch this reads every admitted control source file: `census/test_ext_census.py` checks that each file has a described
# class or a class in one of the left-out lists. A class whose let shape depends on a creation argument is left out as in the sixth batch's
# list (`variadic table`, which `control/ext.rs` lowers only at the rows of the lines' lets), and so is one whose constructor heap no one rule over the creation
# float fits.
R_GROW_H = ("its source includes `common/grow.h`, which is not vendored (the library's `grow.c` it belongs to allocates with "
            "`getbytes` and `resizebytes`), so it does not compile against the vendored headers")
R_SECOND_PD_NEW = ("the runtime allows one `pd_new` in a constructor and returns NULL for a second, which the source writes through")
LEFT_OUT_CONTROL_EIGHTH = [
    ("iter", R_GROW_H),
    ("spray", "its constructor calls `pd_new` twice (`spray.c` lines 90 and 97): %s (`x->x_nouts = nouts`, line 98: exit -11)"
     % R_SECOND_PD_NEW),
    ("decode", "its number of outlets is its creation float (one by default, up to 512: `variadic table` over the probed floats "
               "1, 3 and 5), a let shape not described here yet (`control/ext.rs` lowers a `variadic table` class only "
               "at the rows of its `inlets` / `outlets` lines' lets)"),
    ("spell", "it sends one float per character of the number, symbol, selector or list element it spells, padded to its first "
              "creation float, so no bound in a `sends` line holds beyond the probed arguments (the generator measured 5 for "
              "`symbol x` with a minimum size of 5, and 8 for the selector `anything`)"),
    ("uzi", "its first two outlets send `bang`, as `togedge`'s do, and it sends as many `bang`s from the first outlet and floats "
            "from the third as its count, which its creation float, its right inlet or a `float` sets, so no bound holds (the "
            "generator measured 100000 for the largest float it sent and 100 for a `bang` after the right inlet got 100)"),
    ("Clip", R_GROW_H),
    ("bucket", "its number of outlets is its creation float (`variadic table`), and its constructor allocates the values and the "
               "outlet pointers (`getbytes`): `heap_ctor` measured 32, 32, 48 and 80 for no argument, 1, 3 and 5, which no one rule "
               "over the creation float fits"),
    ("cycle", "its number of outlets is its creation float (`variadic table`), and its constructor allocates the outlet array "
              "(`getbytes`): `heap_ctor` measured 16, 16, 32 and 48 for no argument, 2, 3 and 5, which no one rule fits; its "
              "outlets have no type"),
    ("unjoin", "its number of outlets is its first creation float plus one, and its constructor allocates the outlet array "
               "(`getbytes`): `heap_ctor` measured 32, 32, 32 and 48 for no argument, 2, 3 and 5, which no one rule fits; its "
               "outlets have no type"),
    ("borax", "it reads the logical time (`clock_getlogicaltime`) and sends five floats for a note, and its `bang2` inlet sends "
              "five for each of up to 128 notes held and resets it, but the generator's `sends` line cannot state that: it reads "
              "`float=none` and `bang2=none`, since it sets each inlet with a float (for `bang2` a reset) before the notes and "
              "probes only non-integer pitches"),
    ("thresh", R_GROW_H),
    ("fromsymbol", "it calls `isdigit`, which links `__ctype_b_loc`, a libc symbol outside the allowed set"),
    ("round", "outlet 0 is a list outlet whose length is 0/1/3/9 atoms, not one constant of 1..64 atoms (the generator's refusal)"),
    ("midiparse", "outlet 1 is a list outlet whose length is never sent, not one constant of 1..64 atoms (the generator's refusal)"),
    ("past", "its only outlet sends `bang`, as `togedge`'s do, and its constructor allocates for its creation arguments "
             "(`heap_ctor` measured 0 for no argument and 16 for `1 2 3`)"),
    ("match", R_GROW_H),
    ("prepend", R_GROW_H),
    ("pong", "outlet 0 is a list outlet whose length is 0/1/3/9 atoms, not one constant of 1..64 atoms (the generator's refusal)"),
    ("funnel", "its constructor makes its proxy objects with `pd_new` before its own `pd_new` (`funnel.c` lines 289 and 295): "
               + R_SECOND_PD_NEW + " (`x->x_numactual`, line 296: exit -11)"),
    ("substitute", R_GROW_H),
    ("counter", "its constructor calls `pd_new` for the object and then four times for its inlets' proxy objects (`counter.c` "
                "lines 444 and 524): " + R_SECOND_PD_NEW + " (`p_master`, line 525: exit -11)"),
]

# (name, symbol pattern, the symbols as the document words them). The first category with a matching undefined symbol is the
# cause. `files` and `threads` have no class in cyclone's population; they stay so the rule covers them.
CATEGORIES = [
    ("gui", r"^(sys_vgui|sys_gui|gfxstub_.*|glist_.*|sys_hostfontsize|sys_font|text_[xy]pix|gobj_shouldvis|class_setwidget|"
            r"canvas_deletelinesfor|canvas_fixlinesfor|pd_undo_set_objectstate|obj_saveformat|canvas_realizedollar|canvas_class)$",
     "`sys_vgui`, `sys_gui`, `gfxstub_*`, `glist_*`, `class_setwidget`, `sys_hostfontsize`"),
    ("patch topology", r"^(linetraverser_.*|obj_nexttraverseoutlet|obj_starttraverseoutlet|obj_findsignalscalar|obj_noutlets|"
                       r"pd_checkobject|canvas_setcurrent|canvas_unsetcurrent|sys_noloadbang)$",
     "`linetraverser_*`, `obj_nexttraverseoutlet`, `obj_findsignalscalar`, `canvas_setcurrent`"),
    ("files", r"^(canvas_open|open_via_path|sys_fopen|sys_close|canvas_makefilename|canvas_getdir|binbuf_read|binbuf_write|"
              r"sys_bashfilename|fopen|fclose|fread|fwrite|fgets|fgetc|fseek|opendir|closedir|readdir|rewinddir|close|"
              r"getenv|__errno_location|strerror)$",
     "`canvas_open`, `open_via_path`, `fopen`, `fread`, `opendir`, `getenv`"),
    ("threads", r"^(pthread_.*|sched_yield)$", "`pthread_*`, `sched_yield`"),
    ("named state", r"^(pd_bind|pd_unbind|pd_findbyclass|pd_pushsym|pd_popsym|garray_.*|pd_typedmess)$",
     "`pd_bind`, `pd_unbind`, `pd_findbyclass`, `garray_*`, `pd_pushsym`"),
    ("proxy inlets", r"^(class_addpointer|outlet_pointer|pd_pointer|s_pointer|s__X)$",
     "`class_addpointer` (the proxy-inlet pattern of `bondo`, `buddy`, `gate`, `switch`)"),
    ("text / binbuf", r"^(binbuf_.*|atom_string)$", "`binbuf_*`, `atom_string`"),
    ("stdio / os", r"^(sys_getrealtime|time|rand|srand|stderr|fprintf|fputs|fputc)$",
     "`stderr`, `fprintf`, `time`, `rand`, `sys_getrealtime`"),
    ("heap", r"^(malloc|calloc|realloc|free)$", "`malloc`, `calloc`, `realloc`, `free`"),
]
# The symbols a class of the manifest's `tables` lines may need beyond the runtime set: the table lookup the runtime serves over
# the patch's tables (`pd_findbyclass` of `garray_class`, `garray_getfloatwords`; `garray_usedindsp` and `garray_redraw` do
# nothing), and the `fprintf` to `stderr` of the shared cybuf.c's `cybuf_bug`, a consistency report of a table it found and then
# missed, which a table that is never resized does not reach.
TABLE_CALLS = frozenset(["pd_findbyclass", "garray_class", "garray_getfloatwords", "garray_usedindsp", "garray_redraw",
                         "fprintf", "stderr"])
CAT = [(n, re.compile(rx)) for n, rx, _ in CATEGORIES]
CATEGORY_NAMES = [n for n, _, _ in CATEGORIES]
OUTLET_CALLS = ("outlet_float", "outlet_bang", "outlet_list", "outlet_symbol", "outlet_anything", "pd_float")
KINDS = ["control", "mixed", "signal"]


# ---------------------------------------------------------------- coverage: compile, nm -u

def cc_tool():
    return os.environ.get("CC", "cc")


# A C string or character literal (kept whole) or a comment (dropped): one scan, so a `//` inside a string is not a comment
# and a quote inside a comment does not open a string.
C_TOKEN = re.compile(r'"(?:\\.|[^"\\\n])*"|\'(?:\\.|[^\'\\\n])*\'|/\*.*?\*/|//[^\n]*', re.S)


def strip_comments(text):
    """`text` without its C block and line comments (each block comment keeps its newlines); string and character literals stay."""
    def keep(m):
        t = m.group(0)
        return t if t[0] in "\"'" else "".join(ch for ch in t if ch == "\n") if t.startswith("/*") else ""
    return C_TOKEN.sub(keep, text)


def api_names(pd):
    """Every name Pd's public headers declare (`EXTERN` functions and variables, function-like macros)."""
    names = set()
    for h in ("m_pd.h", "m_imp.h", "g_canvas.h", "s_stuff.h", "g_all_guis.h"):
        p = os.path.join(pd, "src", h)
        if not os.path.exists(p):
            continue
        t = open(p, errors="replace").read()
        for m in re.finditer(r"^EXTERN\s+[^;(]*?\b([A-Za-z_][A-Za-z0-9_]*)\s*\(", t, re.M):
            names.add(m.group(1))
        for m in re.finditer(r"^EXTERN\s+[^;(]*?\b([A-Za-z_][A-Za-z0-9_]*)\s*(\[[^\]]*\])?\s*[;,=]", t, re.M):
            names.add(m.group(1))
        for m in re.finditer(r"^EXTERN\s+t_\w+\s+((?:\w+\s*,\s*)+\w+)\s*;", t, re.M):
            names.update(x.strip() for x in m.group(1).split(","))
        for m in re.finditer(r"^#\s*define\s+([a-z_][A-Za-z0-9_]*)\(", t, re.M):
            names.add(m.group(1))
    return names


def compile_object(src, obj, pd, lib):
    flags = ["-O0", "-w", "-DPD", "-fno-builtin", "-I", os.path.join(pd, "src"), "-I", os.path.join(lib, "shared"),
             "-I", lib]
    r = subprocess.run([cc_tool(), "-c", src, "-o", obj] + flags, capture_output=True, text=True)
    return r.returncode == 0, r.stderr


def nm_symbols(obj, flag):
    r = subprocess.run(["nm", flag, obj], capture_output=True, text=True)
    return [ln.split()[-1] for ln in r.stdout.splitlines() if ln.split()]


def coverage(pd, lib, out):
    """Compile the library's class sources and shared sources; one row per class source file:
    (file, kind, classes, status, undefined Pd API, undefined other [| shared:files]). Writes OUT/cov_files.tsv."""
    os.makedirs(out, exist_ok=True)
    api = api_names(pd)
    shared_def, shared_und = {}, {}
    for src in sorted(glob.glob(os.path.join(lib, "shared", "**", "*.c"), recursive=True)):
        obj = os.path.join(out, "sh_" + re.sub(r"\W", "_", os.path.relpath(src, lib)) + ".o")
        ok, _ = compile_object(src, obj, pd, lib)
        if not ok:
            continue
        shared_def[src] = set(nm_symbols(obj, "--defined-only"))
        shared_und[src] = set(nm_symbols(obj, "-u"))
    sym2shared = {}
    for s, d in shared_def.items():
        for x in d:
            sym2shared.setdefault(x, s)
    rows = []
    for kind in ("audio", "control"):
        for src in sorted(glob.glob(os.path.join(lib, "cyclone_objects", "binaries", kind, "*.c"))):
            name = os.path.basename(src)
            text = strip_comments(open(src, errors="replace").read())
            classes = sorted(set(re.findall(r'class_new\s*\(\s*gensym\s*\(\s*"([^"]+)"', text)))
            obj = os.path.join(out, "cy_%s_%s.o" % (kind, name))
            ok, err = compile_object(src, obj, pd, lib)
            if not ok:
                first = next((ln for ln in err.splitlines() if "error" in ln), "")[:160]
                rows.append(("%s/%s" % (kind, name), kind, ",".join(classes), "nocompile", "", first))
                continue
            und = set(nm_symbols(obj, "-u"))
            defd = set(nm_symbols(obj, "--defined-only"))
            # close over the library's shared C files
            seen, todo = set(), [x for x in und if x in sym2shared]
            while todo:
                x = todo.pop()
                s = sym2shared[x]
                if s in seen:
                    continue
                seen.add(s)
                und |= shared_und[s]
                todo += [y for y in shared_und[s] if y in sym2shared and sym2shared[y] not in seen]
            und = {x for x in und if x not in sym2shared and x not in defd}
            for s in seen:
                und -= shared_def[s]
            und = {x for x in und if x != "_GLOBAL_OFFSET_TABLE_" and not x.startswith("__stack_chk")}
            papi = sorted(x for x in und if x in api)
            other = sorted(x for x in und if x not in api)
            shared = (" | shared:" + ",".join(os.path.basename(s) for s in sorted(seen))) if seen else ""
            rows.append(("%s/%s" % (kind, name), kind, ",".join(classes), "ok", " ".join(papi),
                         " ".join(other) + shared))
    with open(os.path.join(out, "cov_files.tsv"), "w") as f:
        for r in rows:
            f.write("\t".join(r) + "\n")
    return rows


# ---------------------------------------------------------------- the rule

def read_inventory(path):
    """(class, status) of the library's compiled classes that are not also vanilla; status is the inventory's first word
    of the pdlang (pdlang mode) column: unknown, lowered, refused."""
    classes = []
    for ln in open(path, encoding="utf-8"):
        f = ln.rstrip("\n").split("\t")
        if len(f) > 4 and f[0] == LIBRARY and f[2] == "compiled" and f[3] == "":
            classes.append((f[1], f[4].split(":")[0]))
    return classes


def table_classes():
    """The classes of manifest.txt's `tables` lines: the table readers pdlang builds over a table of the patch."""
    with open(MANIFEST_TXT, encoding="utf-8") as f:
        return [ln.split()[1] for ln in f if ln.split()[:1] == ["tables"] and len(ln.split()) > 1]


def classify(row, allowed=frozenset()):
    """(outcome, first cause symbol) of one coverage row: admitted, a category of CATEGORIES, `unlisted Pd API` (a Pd symbol
    outside EXTRT) or `nocompile`; the symbols of `allowed` (TABLE_CALLS for a class of `table_classes`) cause nothing."""
    status, papi, other = row[3], row[4].split(), row[5].split(" | ")[0].split()
    if status != "ok":
        return "nocompile", ""
    und = [s for s in papi + other if s not in allowed]
    for name, rx in CAT:
        hit = [s for s in und if rx.match(s)]
        if hit:
            return name, hit[0]
    miss = sorted(s for s in papi if s not in EXTRT and s not in allowed)
    if miss:
        return "unlisted Pd API", miss[0]
    return "admitted", ""


def kind_of(row):
    """control / mixed (a `dsp_add` and a control outlet call) / signal, of an admitted file's Pd API."""
    pa = row[4].split()
    sig = "dsp_add" in pa
    ctl = any(x in pa for x in OUTLET_CALLS)
    return "mixed" if sig and ctl else "signal" if sig else "control"


class Census:
    """The inventory's classes with their coverage rows; `lib` is read for each source file's text."""

    def __init__(self, inventory, cov_tsv, lib):
        self.rows = {}
        for ln in open(cov_tsv):
            f = ln.rstrip("\n").split("\t")
            self.rows[f[0]] = f
        self.texts = {k: strip_comments(open(os.path.join(lib, "cyclone_objects", "binaries", k), errors="replace").read())
                      for k in self.rows}
        self.classes = read_inventory(inventory)
        self.unknown = [c for c, s in self.classes if s == "unknown"]

    def file_of(self, cls):
        """The source files defining a class: `class_new` / `class_addcreator` of its name, else any `gensym("name")`; text in a
        comment never counts (`texts` has no comments)."""
        q = re.escape(cls)
        strict = [k for k, t in self.texts.items()
                  if re.search(r'class_new\s*\(\s*gensym\s*\(\s*"%s"' % q, t)
                  or re.search(r'class_addcreator\s*\([^;]*?gensym\s*\(\s*"%s"' % q, t)]
        return strict or [k for k, t in self.texts.items() if 'gensym("%s")' % cls in t]

    def results(self):
        """One (class, source file, outcome, first cause symbol, kind) per unknown class, in inventory order; a class with
        no source file has outcome `unmapped`."""
        out = []
        for c in self.unknown:
            fs = self.file_of(c)
            if not fs:
                out.append((c, "", "unmapped", "", ""))
                continue
            row = self.rows[fs[0]]
            outcome, sym = classify(row, TABLE_CALLS if c in table_classes() else frozenset())
            out.append((c, fs[0], outcome, sym, kind_of(row) if outcome == "admitted" else ""))
        return out


def diagnostic(cls, outcome, symbol):
    """The refusal text for a class that is not admitted."""
    if outcome == "admitted":
        raise ValueError("class %r is admitted" % cls)
    if outcome in CATEGORY_NAMES:
        why = "%s: `%s`" % (outcome, symbol)
    elif outcome == "unlisted Pd API":
        why = "Pd API outside the externals runtime set: `%s`" % symbol
    elif outcome == "nocompile":
        why = "its source does not compile against m_pd.h"
    elif outcome == "unmapped":
        why = "no source file defines it"
    else:
        raise ValueError("unknown outcome %r" % outcome)
    return "%s `%s`: not admitted (%s); see docs/EXTERNALS.md" % (LIBRARY, cls, why)


def write_results(rows, out):
    out.write("\t".join(RESULT_HEADER) + "\n")
    for r in rows:
        out.write("\t".join(r) + "\n")


def read_results(path):
    lines = open(path, encoding="utf-8").read().splitlines()
    if lines[0].split("\t") != RESULT_HEADER:
        raise ValueError("%s: unexpected header %r" % (path, lines[0]))
    return [tuple(ln.split("\t")) for ln in lines[1:]]


def cmd_rule(census, show_list, out):
    p = lambda *a: print(*a, file=out)  # noqa: E731
    p("%s compiled classes not also vanilla:" % LIBRARY, len(census.classes), collections.Counter(s for _, s in census.classes))
    tally, kind_tally, detail, missing = collections.Counter(), collections.Counter(), collections.defaultdict(list), []
    for c in census.unknown:
        fs = census.file_of(c)
        if not fs:
            missing.append(c)
            continue
        row = census.rows[fs[0]]
        why, _ = classify(row, TABLE_CALLS if c in table_classes() else frozenset())
        tally[why] += 1
        detail[why].append((c, fs[0]))
        if why == "admitted":
            pa = row[4].split()
            k = kind_of(row)
            kind_tally["mixed (dsp_add + control outlet call)" if k == "mixed" else
                       "signal (dsp_add, no control outlet call)" if k == "signal" else "control"] += 1
            if "clock_new" in pa:
                kind_tally["  of which use a clock"] += 1
            if any(x in pa for x in ("getbytes", "resizebytes")):
                kind_tally["  of which allocate (getbytes / resizebytes)"] += 1
    p("unknown classes:", len(census.unknown), "mapped to a source file:", len(census.unknown) - len(missing),
      "unmapped:", missing)
    for why, n in sorted(tally.items(), key=lambda kv: (kv[0] != "admitted", -kv[1])):
        p("%4d  %s" % (n, why))
    if show_list:
        for why, v in detail.items():
            p("##", why, len(v))
            for c, k in sorted(v):
                p("  ", c, k)
    p("admitted by kind:", dict(kind_tally))
    p("source files:", len(census.rows), dict(collections.Counter(classify(r)[0] for r in census.rows.values())))


def tier_classes(census, runtime):
    """(class, source file) of the unknown classes a runtime of the given API names would admit (no refusal category, every Pd
    API symbol in it)."""
    found = []
    for c in census.unknown:
        k = census.file_of(c)
        if not k:
            continue
        r = census.rows[k[0]]
        if r[3] != "ok":
            continue
        und = r[4].split() + r[5].split(" | ")[0].split()
        if any(rx.match(s) for _, rx in CAT for s in und):
            continue
        if all(s in runtime for s in r[4].split()):
            found.append((c, k[0]))
    return found


def tier_count(census, runtime):
    return len(tier_classes(census, runtime))


def cmd_tiers(census, out, show_list=False):
    for i, (what, runtime) in enumerate([("the first five classes' API", TIER_1), ("+ the message surface", TIER_2),
                                      ("the runtime set EXTRT lists", EXTRT)], 1):
        found = tier_classes(census, runtime)
        print("tier %d (%s: %d API names): %d classes" % (i, what, len(runtime), len(found)), file=out)
        if show_list and i == 1:
            for c, f in sorted(found):
                print("  %s\t%s" % (c, f), file=out)


def cmd_table(census, nm_five, out):
    """The m_pd.h API calls of the admitted source files and of the five classes the runtime was first built for."""
    adm = {fs[0] for c in census.unknown for fs in [census.file_of(c)] if fs and classify(census.rows[fs[0]])[0] == "admitted"}
    cnt = collections.Counter()
    for k in adm:
        for f in set(census.rows[k][4].split()):
            cnt[f] += 1
    f5 = collections.defaultdict(set)
    for ln in open(nm_five):
        m = re.match(r"undefined in ext_(\w+)\.o .*?: (.*)", ln)
        if m:
            for f in m.group(2).split():
                f5[f].add(m.group(1))
    print("admitted %s source files:" % LIBRARY, len(adm), file=out)
    print("%-22s %6s %6s  %s" % ("function", "five", "admit", "runtime"), file=out)
    for f in sorted(set(cnt) | set(f5), key=lambda f: (-len(f5.get(f, ())), -cnt.get(f, 0), f)):
        beh = "stub" if f in STUBS else "real" if f in EXTRT else "-"
        print("%-22s %6d %6d  %s" % (f, len(f5.get(f, ())), cnt.get(f, 0), beh), file=out)


# ---------------------------------------------------------------- the committed table and the document

def committed_table():
    """(path, library commit) of the committed per-class table `<library>-<commit>.tsv`."""
    found = sorted(glob.glob(os.path.join(TESTDATA, "%s-*.tsv" % LIBRARY)))
    found = [p for p in found if os.path.basename(p) != os.path.basename(INVENTORY)]
    if len(found) != 1:
        raise SystemExit("ext_census: expected one %s-<commit>.tsv under %s, found %d" % (LIBRARY, TESTDATA, len(found)))
    return found[0], os.path.basename(found[0])[len(LIBRARY) + 1:-len(".tsv")]


def md(s):
    return s.replace("|", "\\|")


def read_desc(cls):
    """The fields of a class's descriptor descriptors/<class>.desc (first word of each line is the key); a class of Pd's
    extra/ (`PD_EXTRA_DESCRIBED`) is pdlang's, read from $PDLANG/externals/descriptors (the Makefile's PDLANG)."""
    path = os.path.join(ROOT, "descriptors", cls + ".desc")
    if cls in PD_EXTRA_DESCRIBED:
        if not os.environ.get("PDLANG"):
            sys.exit("ext_census: set PDLANG to a pdlang checkout (the descriptor of %s is pdlang's)" % cls)
        path = os.path.join(os.environ["PDLANG"], "externals", "descriptors", cls + ".desc")
    d = {}
    with open(path, encoding="utf-8") as f:
        for ln in f:
            k, _, v = ln.rstrip("\n").partition(" ")
            if k:
                d[k] = v.strip()
    return d


def batch_group(d):
    """`a` when every let of the descriptor is a signal, there is no clock and the only methods are `dsp` and the signal inlet's
    own (`signal`); `c` when no let is a signal (a control class); else `b` (a signal inlet with control inlets, control messages
    or control outlets). The generator refuses a class that allocates in perform; heap_ctor must be 0 for groups (a) and (b)."""
    lets = d["inlets"].split() + d["outlets"].split()
    methods = [m for m in d["methods"].split() if m not in ("signal", "dsp(!)")]
    if not any(t[0] == "s" for t in lets):
        return "c"
    return "a" if all(t == "s" for t in lets) and d["clocks"] == "0" and not methods else "b"


PD_FLOAT_ON_MEMBER = re.compile(r"\bpd_float\s*\(\s*\(\s*t_pd\s*\*\s*\)\s*\w+\s*->\s*(\w+)\s*,")
PD_FLOAT_ON_NEW_INLET = re.compile(r"\bpd_float\s*\(\s*\(\s*t_pd\s*\*\s*\)\s*(?:signal)?inlet_new\s*\(")


def inlet_pd_float(source):
    """True when C `source` calls `pd_float` on an inlet it made with `inlet_new` or `signalinlet_new`: the signal-or-float idiom,
    `x->member = inlet_new(..., &s_signal, &s_signal); pd_float((t_pd *)x->member, f)`, or the call on the new inlet itself,
    `pd_float((t_pd *)inlet_new(...), f)`. Such a class gives the inlet its first scalar value that way; the runtime keeps it and
    the descriptor's `inlet_scalars` line is derived from it."""
    text = strip_comments(source)
    return PD_FLOAT_ON_NEW_INLET.search(text) is not None or any(
        re.search(r"->\s*%s\s*=\s*(?:signal)?inlet_new\s*\(" % re.escape(m), text) for m in PD_FLOAT_ON_MEMBER.findall(text))


MANIFEST_TXT = os.path.join(ROOT, "manifest.txt")


def class_list(kinds):
    """The classes of manifest.txt whose kind is one of `kinds`, in the manifest's order (the kind says how pdlang builds a
    class: `signal` a unit, `mixed` a unit and a call target, `control` a call target, `described` not lowered)."""
    names = []
    with open(MANIFEST_TXT, encoding="utf-8") as f:
        for ln in f:
            if "|" in ln and not ln.lstrip().startswith("#"):
                cols = [c.strip() for c in ln.split("|")]
                if cols[5] in kinds:
                    names.append(cols[0])
    return names


def lowered_unit_classes():
    """The classes libpd / pdlang mode lower as signal units: the manifest's `signal` and `mixed` ones."""
    return class_list(("signal", "mixed"))


def lowered_control_classes():
    """The classes libpd / pdlang mode lower on the run-time control queue only: the manifest's `control` ones."""
    return class_list(("control",))


def lowered_classes():
    """Every C external libpd / pdlang mode lower: the signal units, then the control classes."""
    return lowered_unit_classes() + lowered_control_classes()


def name_list(names):
    """`a`, `b` and `c` (backquoted, in the order given)."""
    q = ["`%s`" % md(n) for n in names]
    return q[0] if len(q) == 1 else ", ".join(q[:-1]) + " and " + q[-1]


def vendored_path(cls_file):
    """The tree path of the vendored copy of the census table's source file `cls_file`: `audio/clip.c` is
    `src/clip.c`, `control/rdiv.c` is `src/control/rdiv.c` (a control source can share its
    file name with an audio one)."""
    sub = "control/" if cls_file.startswith("control/") else ""
    return "src/%s%s" % (sub, os.path.basename(cls_file))


def vendored_source(cls_file):
    """The vendored C text of the class whose source file in the census table is `cls_file` (`audio/clip.c`)."""
    with open(os.path.join(ROOT, vendored_path(cls_file)), encoding="utf-8") as f:
        return f.read()


def parse_sends(value):
    """The `sends` value of a descriptor (`bang=0:1,1:1 float=0:1 clear=none`) as {selector: {outlet: count}}, in line order: the
    most messages one call of the method sends from each outlet, `None` for `unbounded`; a method that sends nothing has {}."""
    out = {}
    for entry in () if value == "(none)" else value.split():
        sel, _, rest = entry.partition("=")
        out[sel] = {} if rest == "none" else {
            int(o): None if n == "unbounded" else int(n) for o, _, n in (p.partition(":") for p in rest.split(","))}
    return out


def messages_per_call(d):
    """The most messages one call of a control class sends, read from the descriptor's `sends` line: for each method the counts
    of its outlets added (an upper bound where the method sends from one outlet or another on each call, as `split`), the
    largest over the methods; `None` when a count depends on the state the object holds. A class that sends more than one
    says so in its table row: the control seam's arms run at most once per call."""
    if "sends" not in d:
        raise SystemExit("ext_census: the descriptor of %s has no `sends` line" % d["class"])
    totals = [None if None in outs.values() else sum(outs.values()) for outs in parse_sends(d["sends"]).values()]
    return None if None in totals else max(totals, default=0)


def messages_cell(d):
    """The table cell of `messages_per_call`: `1`, `up to N` or `unbounded`."""
    n = messages_per_call(d)
    return "unbounded" if n is None else "%d" % n if n == 1 else "up to %d" % n


def control_table(a, batch, descs, by_class):
    """The table of a batch of described control classes, one row per class of `batch`, written through the line sink `a`."""
    a("| Described class | Source file | Inlets | Outlets | Methods | Creation | Size rule | Group | Messages per call | Vendored as |")
    a("|---|---|---|---|---|---|---|---|---|---|")
    for c in batch:
        f, d = by_class[c][1], descs[c]
        a("| `%s` | `%s` | `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (%s) | %s | `%s` |" % (
            md(c), f, d["inlets"], d["outlets"], d["methods"], d["creation"], d["size"], d["heap_ctor"], batch_group(d),
            messages_cell(d), vendored_path(f)))


def batch_table(a, batch, descs, by_class):
    """The table of a batch of described classes that build signal-or-float inlets (the third and fourth batches), one row per
    class of `batch`, written through the line sink `a`; `descs` holds each class's descriptor fields."""
    a("| Described class | Source file | Inlets | Outlets | Size rule | Group | `pd_float` on its inlet | `inlet_scalars` | Vendored as |")
    a("|---|---|---|---|---|---|---|---|---|")
    for c in batch:
        f, d = by_class[c][1], descs[c]
        a("| `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (%s) | %s | %s | `src/%s` |" % (
            md(c), f, d["inlets"], d["outlets"], d["size"], d["heap_ctor"], batch_group(d),
            "yes" if inlet_pd_float(vendored_source(f)) else "no",
            "`%s`" % d["inlet_scalars"] if "inlet_scalars" in d else "none", os.path.basename(f)))


def totals(rows):
    """(outcome -> count, admitted by kind, admitted source files)."""
    by_outcome = collections.Counter(r[2] for r in rows)
    by_kind = collections.Counter(r[4] for r in rows if r[2] == "admitted")
    files = {r[1] for r in rows if r[2] == "admitted"}
    return by_outcome, by_kind, files


def render_doc(rows, commit, inventory):
    by_outcome, by_kind, files = totals(rows)
    inv = collections.Counter(s for _, s in read_inventory(inventory))
    refused = [r for r in rows if r[2] not in ("admitted", "unmapped")]
    cats = [n for n in CATEGORY_NAMES + ["unlisted Pd API", "nocompile"] if by_outcome.get(n)]
    mapped = len(rows) - by_outcome.get("unmapped", 0)
    L = []
    a = L.append
    a("# Externals: the cyclone subset")
    a("")
    a("The admitted and refused classes of cyclone (the curated subset of cyclone that pdlang builds) and the diagnostic each refusal gets.")
    a("Generated by `python3 census/ext_census.py doc` from `census/testdata/%s-%s.tsv`; do not edit it."
      % (LIBRARY, commit))
    a("`python3 census/ext_census.py doc --check` fails when this file differs from the table (`make check` runs it).")
    a("The design is `docs/DESIGN-externals.md` (section 1.8 states the rule, section 5 the build plan).")
    a("")
    a("No compiler file reads the table or the diagnostics yet: this is the published list and the tool that recomputes it.")
    a("A later change makes the driver print the diagnostic when a patch names a refused class.")
    a("")
    a("## Source and licence")
    a("")
    a("- Library: cyclone, `pd-cyclone` at commit `%s`; Pd 0.56-5's `m_pd.h` (`sh tests/tools/pd_src.sh` prints its source path)." % commit)
    a("- Licence: the library's `pd-cyclone/LICENSE.txt` (standard improved BSD; each file keeps its copyright notice), except for a "
      "file whose header names another: `control/listfunnel.c`, from maxlib, is GPL-2.0-or-later (each file's licence is its "
      "`PROVENANCE` line).")
    a("- This repository vendors the cyclone source of the described classes only (`src/`, one line per file in "
      "`PROVENANCE`): for every other class the table holds class names, source paths and symbol names only.")
    a("")
    a("## Selection rule")
    a("")
    a("1. **Population.** The compiled %s classes that the 2026-11-12 inventory records as unknown to pdlang: **%d** "
      "(of %d compiled non-vanilla names; %d are already lowered by hvcc mode, %d refused; vanilla-named classes are out of scope)."
      % (LIBRARY, len(rows), sum(inv.values()), inv.get("lowered", 0), inv.get("refused", 0)))
    a("2. **Undefined symbols.** For each class, its source file plus the closure of the library's `shared/` C files it links is "
      "compiled with the host `cc` against Pd's `m_pd.h`; `nm -u` lists the Pd API it calls and the libc / libm symbols it needs "
      "(`ext_census.py coverage`).")
    a("3. **Admit or refuse.** A class is **admitted** when none of its undefined symbols is in a refusal category (the table "
      "below) and every Pd API symbol is in the runtime set (%d names, `EXTRT` in `census/ext_census.py`). Otherwise it is refused, "
      "with the first matching category (in the order of the table) and the first matching symbol as its cause "
      "(`ext_census.py rule`). A class `manifest.txt` lists under `tables` may also call the table calls of `TABLE_CALLS` "
      "(the tenth batch)." % len(EXTRT))
    a("")
    a("Admitted means the class can be described and linked, not that its output has been compared with libpd: that is each "
      "descriptor batch's own probes. The rule is static, so a class the descriptor generator cannot describe later leaves the "
      "admitted set then.")
    a("")
    a("## Outcomes")
    a("")
    a("| Outcome | Classes | Symbols that cause it |")
    a("|---|---|---|")
    a("| **admitted** | **%d** (in %d source files) | the runtime set |" % (by_outcome.get("admitted", 0), len(files)))
    descs = {n: d for n, _, d in CATEGORIES}
    descs["unlisted Pd API"] = "a Pd symbol outside the externals runtime set"
    descs["nocompile"] = "the source does not compile against `m_pd.h`"
    for n in cats:
        a("| refused: %s | %d | %s |" % (n, by_outcome[n], descs[n]))
    a("| not mapped to a file | %d | `%s` (aliases made in `cyclone_lib.c`, the library class, and two creators that only a comment names) |"
      % (by_outcome.get("unmapped", 0), "`, `".join(r[0] for r in rows if r[2] == "unmapped")))
    a("")
    a("%s = %d classes; %d are mapped to a source file. Admitted by kind: %s." % (
        " + ".join(str(by_outcome[n]) for n in ["admitted"] + cats + (["unmapped"] if by_outcome.get("unmapped") else [])),
        len(rows), mapped, ", ".join("%s %d" % (k, by_kind.get(k, 0)) for k in KINDS)))
    a("Kinds: control (no `dsp_add`), mixed (`dsp_add` and a control outlet call), signal (`dsp_add` only).")
    a("")
    by_class = {r[0]: r for r in rows}
    a("## Described classes")
    a("")
    a("Tier 1 is the admitted classes whose Pd API calls are all among the %d names the first five classes need "
      "(`ext_census.py tiers --list`, which prints it as tier 1): %d classes. A class is **described** when `tests/tools/ext_descgen.py` "
      "runs its vendored C through the runtime and writes `descriptors/<class>.desc`, and its inlet and outlet kinds equal "
      "those of the class created in the image's libpd (`ext_descgen.py --check`). Of the described classes, %s "
      "lower in libpd and pdlang mode as signal units run by the runtime "
      "(the `signal` and `mixed` kinds of `manifest.txt`), and %s lower as control classes the "
      "run-time queue calls (its `control` kind); the others are not lowered yet."
      % (len(TIER_1), len(TIER1_DESCRIBED) + len(NOT_DESCRIBED), name_list(lowered_unit_classes()),
         name_list(lowered_control_classes())))
    a("")
    every = sorted(PD_EXTRA_DESCRIBED + DESCRIBED)
    groups = collections.Counter(batch_group(read_desc(c)) for c in every)
    a("%d classes are described: %d from Pd's `extra` library (%s) and %d from cyclone (%d in tier 1, %d in the second batch, %d in "
      "the third, %d in the fourth, %d in the fifth, %d in the sixth, %d in the seventh, %d in the eighth, %d in the ninth and "
      "%d in the tenth). "
      "By `batch_group`, "
      "computed from each descriptor (group (a): every let a signal and no message but `dsp`; group (b): a signal inlet with "
      "control inlets, control outlets or messages; group (c): no signal let, a control class): group (a) %d, group (b) %d, "
      "group (c) %d." % (
          len(every), len(PD_EXTRA_DESCRIBED), name_list(PD_EXTRA_DESCRIBED), len(DESCRIBED), len(TIER1_DESCRIBED),
          len(SECOND_BATCH), len(THIRD_BATCH), len(FOURTH_BATCH), len(FIFTH_BATCH), len(SIXTH_BATCH), len(SEVENTH_BATCH),
          len(EIGHTH_BATCH), len(NINTH_BATCH), len(TENTH_BATCH), groups["a"], groups["b"], groups["c"]))
    a("")
    a("### Tier 1")
    a("")
    a("| Described class | Source file | Vendored as |")
    a("|---|---|---|")
    for c in TIER1_DESCRIBED:
        f = by_class[c][1]
        a("| `%s` | `%s` | `src/%s` |" % (md(c), f, os.path.basename(f)))
    a("")
    a("Tier-1 classes with no descriptor:")
    a("")
    a("| Class | Source file | Reason |")
    a("|---|---|---|")
    for c, why in NOT_DESCRIBED:
        a("| `%s` | `%s` | %s |" % (md(c), by_class[c][1], md(why)))
    a("")
    descs = {c: read_desc(c) for c in SECOND_BATCH}
    a("### Second batch")
    a("")
    a("The admitted classes outside tier 1 that read a signal inlet (the audio source files), taken in this order: group (a), "
      "every let a signal, no clock, no allocation, no message but `dsp`; then group (b), a signal inlet with float / list "
      "control inlets or messages and no clock; smallest source first. %d are described." % len(SECOND_BATCH))
    a("")
    a("| Described class | Source file | Inlets | Outlets | Size rule | Group | Vendored as |")
    a("|---|---|---|---|---|---|---|")
    for c in SECOND_BATCH:
        f, d = by_class[c][1], descs[c]
        a("| `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (%s) | `src/%s` |" % (
            md(c), f, d["inlets"], d["outlets"], d["size"], d["heap_ctor"], batch_group(d), os.path.basename(f)))
    a("")
    descs = {c: read_desc(c) for c in THIRD_BATCH}
    a("### Third batch")
    a("")
    a("The same order over the admitted audio classes the second batch left out, up to ten: %d are described, all group (a). Each "
      "builds a second signal-or-float inlet with `inlet_new` and calls `pd_float` on it for the inlet's first scalar value "
      "(`[maximum~ 5]` compares with 5): the \"`pd_float` on its inlet\" column says so, computed from the vendored source "
      "(`inlet_pd_float`). The descriptor records that value in its `inlet_scalars` line, which `tests/tools/ext_descgen.py` derives "
      "by running the constructor under the runtime with different creation arguments: `<inlet>=arg<i>:<default>` is the inlet "
      "whose scalar is creation argument `i` (`default` when it is absent), `:min<m>` a lower bound the constructor applies. "
      "The column \"`inlet_scalars`\" shows it; the compiler reads it to give an unconnected inlet that constant signal "
      "(docs/DESIGN-externals.md section 2.5). Of the third batch, %s lower in libpd and pdlang mode." % (
          len(THIRD_BATCH), name_list([c for c in lowered_classes() if c in THIRD_BATCH])))
    a("")
    batch_table(a, THIRD_BATCH, descs, by_class)
    a("")
    earlier = [c for c in TIER1_DESCRIBED + SECOND_BATCH if inlet_pd_float(vendored_source(by_class[c][1]))]
    a("Of the described classes of tier 1 and the second batch, %s call `pd_float` on an inlet." % (
        ", ".join("`%s`" % md(c) for c in earlier) if earlier else "none"))
    a("")
    descs = {c: read_desc(c) for c in FOURTH_BATCH}
    low = [c for c in lowered_classes() if c in FOURTH_BATCH]
    a("### Fourth batch")
    a("")
    a("The remaining admitted audio classes with no clock and no allocation: %d are described, all group (b), taken smallest "
      "source first. Each has a message of its own beside its signal inlets (`clear`, `range`, `classic`, `lo`, `hi`, the unit "
      "messages of `onepole~` and `svf~`, `float` on `overdrive~`) and builds its extra signal-or-float inlets with `inlet_new` "
      "and `pd_float` like the third batch's; the columns are the third batch's. `inlet_scalars` records the constructor's "
      "values only: a message that calls `pd_float` on an inlet later (`overdrive~`'s `float`, `pong~`'s `range`) changes that "
      "inlet's scalar at run time, which the descriptor does not describe: the lowering refuses a message into the main inlet of "
      "a class with a `float` method (`overdrive~`), so the scalar the descriptor records is the one the lowered unit reads. %s" % (
          len(FOURTH_BATCH), "Of the fourth batch, %s lower in libpd and pdlang mode." % name_list(low) if low
          else "None of the fourth batch is lowered yet."))
    a("")
    batch_table(a, FOURTH_BATCH, descs, by_class)
    a("")
    descs = {c: read_desc(c) for c in FIFTH_BATCH}
    low = [c for c in lowered_classes() if c in FIFTH_BATCH]
    a("### Fifth batch")
    a("")
    a("The first admitted control classes (kind control: no signal let, group (c)), smallest source first: %d are described. Each "
      "takes `bang` and `float`, has no clock, no allocation and no symbol or `anything` method, and sends floats from `float` "
      "outlets, which the control seam already calls (`choice`). Their sources are vendored under `src/control/`, "
      "apart from the audio classes' because `rdiv.c` and `rminus.c` exist in both of cyclone's `binaries/` directories. The "
      "\"Messages per call\" column is the most messages one call sends, read from the descriptor's `sends` line (the counts of a "
      "method's outlets added, the largest over the methods; the seam's arms run at most once per call, so a row above 1 is "
      "described but says so). `mean` also takes a "
      "`list` and the `clear` message. The creation float is the initial value of the right inlet of `rdiv` and `rminus`, and in the "
      "inverse trigonometric and hyperbolic classes the argument of their function whose result a `bang` sends before any "
      "input; `poltocar`, `cartopol` and `mean` take none. `acosh`'s `bang` applies its function to the value it stored, where the "
      "other six send the stored value. The right inlet of `rdiv`, `rminus`, `poltocar` and `cartopol` is made with `floatinlet_new`, "
      "which writes a float into the object and calls no method: where the queue lowers the class a float (or a list of one) "
      "into it is a write through the runtime and any other message is dropped, as Pd's `inlet_wrong` does. %s" % (
          len(FIFTH_BATCH), "Of the fifth batch, %s lower in libpd and pdlang mode." % name_list(low) if low
          else "None of the fifth batch is lowered yet."))
    a("")
    control_table(a, FIFTH_BATCH, descs, by_class)
    a("")
    a("Control classes considered for the fifth batch and left out:")
    a("")
    a("| Class | Source file | Reason |")
    a("|---|---|---|")
    for c, why in LEFT_OUT_CONTROL:
        a("| `%s` | `%s` | %s |" % (md(c), by_class[c][1], md(why)))
    a("")
    descs = {c: read_desc(c) for c in SIXTH_BATCH}
    low = [c for c in lowered_classes() if c in SIXTH_BATCH]
    unbounded = [c for c in SIXTH_BATCH if messages_per_call(descs[c]) is None]
    a("### Sixth batch")
    a("")
    a("The next admitted control classes (group (c)): %d are described, the three the fifth batch's size cap left (`linedrive`, "
      "`maximum`, `minimum`) and then the admitted control classes, the smallest source (in lines) first; the batch stops at `midiflush`, "
      "the twelfth, so the sources larger than `midiflush.c` were not read. Each has no clock, no allocation, no "
      "symbol or `anything` method and a constant-size constructor, and sends floats (`linedrive` a list) from outlets of the "
      "`float` (`list`) type. They take `bang` and `float`, apart from `linedrive` and `split` (`float` only) and `maximum` and "
      "`minimum` (also `list`). `accum`, `peak` and `trough` also take the message of an inlet made with `inlet_new` (`ft1`; "
      "`accum` also `ft2` and `set`), which the descriptor lists as a method taking a float and as the inlet's selector, as for "
      "`peakamp~`; `flush` and `midiflush` also take `clear`. Their sources are vendored under `src/control/`. The "
      "\"Messages per call\" column is the most messages one call sends, read from the descriptor's `sends` line as for the fifth "
      "batch: where one outlet sends several (`xbendout`, `xbendout2` and `xnoteout` send a status byte and two data bytes) it is "
      "that count, and where the count depends on the state the class holds it is `unbounded`: %s (a `bang` flushes every note "
      "held, as many messages as the notes, and a pitch's count is a byte). The seam's arms run at most "
      "once per call, so a row above 1 is described but says so. The creation floats are "
      "`linedrive`'s maximum input, maximum output, curve and delay time, the initial test value of the right inlet of `maximum` "
      "and `minimum`, `split`'s two bounds (its right inlets), the MIDI channel of `xbendout`, `xbendout2` and `xnoteout`, the "
      "start value of `accum`, and the initial value `peak` and `trough` compare with (the first atom of their `A_GIMME` list); "
      "`flush` and `midiflush` take none. The two right inlets of `split` and the right inlet of `maximum` and `minimum` are "
      "`floatinlet_new` ones, written as the fifth batch's are, and `split` has no `bang` method, so a `bang` into it posts an "
      "error in Pd and changes nothing. `maximum` and `minimum` take a list of up to 256 floats (a longer one does nothing in "
      "Pd); the runtime's call buffer holds 256 floats, so where the queue lowers them a message of more floats is refused at "
      "build time. The one outlet of `linedrive` sends a list of two floats (`[value delay]`), which its descriptor records as the "
      "outlet type `c:list2`: the number is the list's length, which the generator measures over every message it probes and "
      "refuses a `list` outlet without one constant length of 1 to 64 atoms for (the runtime's outlet hook carries 64); the queue "
      "lowers such an outlet as an arm of that many floats. Every output but `flush`'s and `midiflush`'s thus depends on a creation argument. %s" % (
          len(SIXTH_BATCH), name_list(unbounded) if unbounded else "none of them",
          "Of the sixth batch, %s lower in libpd and pdlang mode." % name_list(low) if low
          else "None of the sixth batch is lowered yet."))
    a("")
    control_table(a, SIXTH_BATCH, descs, by_class)
    a("")
    a("Control classes considered for the sixth batch and left out:")
    a("")
    a("| Class | Source file | Reason |")
    a("|---|---|---|")
    for c, why in LEFT_OUT_CONTROL_SIXTH:
        a("| `%s` | `%s` | %s |" % (md(c), by_class[c][1], md(why)))
    a("")
    descs = {c: read_desc(c) for c in SEVENTH_BATCH}
    low = [c for c in lowered_classes() if c in SEVENTH_BATCH]
    a("### Seventh batch")
    a("")
    a("`scale`, the control class of cyclone's `scale` (not the audio `scale~` of the fourth batch), which the operator's patch sets "
      "use. It takes up to five creation floats, which set its five `floatinlet_new` right inlets (the minimum and maximum input, "
      "the minimum and maximum output and the exponent), and has a `bang`, a `list` and a `classic` method; a float into its first "
      "inlet reaches the `list` method as a list of one. The `list` method scales every float of the message and sends the result "
      "from the one untyped outlet (`outlet_new(.., 0)`, which the generator writes `c:anything`) with `outlet_list`, except "
      "that a `bang` before any message sends one float with `outlet_float`; a `bang` after a message scales the last list again. "
      "It resizes its two one-atom buffers (`t_resizebytes`) on every message, which the runtime serves by allocating the new block "
      "before it frees the old one, so the descriptor's `heap_msg` is 16 bytes. The outlet sends as many atoms as the list it got, "
      "so its descriptor token is `c:list1` only for what a float, a bang or a list of one sends (the generator measures the "
      "length over the probes whose message carries at most one atom, on an instance that has had no longer one): the queue "
      "lowers that path, and refuses at build time a list of two or more floats, the `classic` message and a symbol or any other "
      "message that is not a float, naming the class. %s" % (
          "`scale` lowers in libpd and pdlang mode." if low else "`scale` is not lowered yet."))
    a("")
    control_table(a, SEVENTH_BATCH, descs, by_class)
    a("")
    descs = {c: read_desc(c) for c in EIGHTH_BATCH}
    low = [c for c in lowered_classes() if c in EIGHTH_BATCH]
    a("### Eighth batch")
    a("")
    a("The control classes of the admitted source files larger than the sixth batch's were all read (`LEFT_OUT_CONTROL_EIGHTH`), so "
      "with this batch and the ninth every admitted control source file has a described class or a class in a left-out list. %d are "
      "described: "
      "`listfunnel`, which turns a float, a symbol, a list or an `anything` message into two-atom lists `[index value]` from its "
      "one `list` outlet (`outlet_list`, `c:list2`: the index starts at the creation float's offset, `offset` sets it; a list or "
      "an `anything` message sends one list per atom, so those two methods have no bound in the `sends` line), and `midiformat`, "
      "which formats a MIDI message of two or three bytes and sends it as floats from its one outlet: a note from a list into the "
      "left inlet, polyphonic aftertouch and a controller from a list into the `lst1` and `lst2` inlets, a program change, channel "
      "pressure and a pitch bend from a float into the `ft3`, `ft4` and `ft5` inlets; its last inlet, a float, sets the channel, "
      "which a creation float also gives (with `@hires`, the resolution of the bend). A class that is not described is listed "
      "below with its measured reason: thirteen of the twenty-one stop at the generator's refusal (an include that is not "
      "vendored, a libc symbol outside the allowed set, a list outlet of a varying length or a second `pd_new`), four (`decode`, "
      "`bucket`, `cycle` and `unjoin`) have a number of outlets set by a creation float, and "
      "four (`spell`, `uzi`, `borax` and `past`) send `bang` or a count of messages that the descriptor's `sends` line cannot "
      "bound. %s" % (
          len(EIGHTH_BATCH), "Of the eighth batch, %s %s in libpd and pdlang mode%s." % (
              name_list(low), "lowers" if len(low) == 1 else "lower",
              LISTFUNNEL_LOWERED if "listfunnel" in low else "") if low
          else "None of the eighth batch is lowered yet."))
    a("")
    control_table(a, EIGHTH_BATCH, descs, by_class)
    a("")
    a("Control classes considered for the eighth batch and left out:")
    a("")
    a("| Class | Source file | Reason |")
    a("|---|---|---|")
    for c, why in LEFT_OUT_CONTROL_EIGHTH:
        a("| `%s` | `%s` | %s |" % (md(c), by_class[c][1], md(why)))
    a("")
    descs = {c: read_desc(c) for c in NINTH_BATCH}
    low = [c for c in lowered_classes() if c in NINTH_BATCH]
    a("### Ninth batch")
    a("")
    a("The two control classes whose inlets are proxy objects the instance owns (`inlet_new(.., &proxy, 0, 0)`), which the runtime "
      "forwards to the proxy class's methods (pdlang's `docs/DESIGN-externals.md` 2.2; the descriptor's `proxy_inlets` line names "
      "each proxy inlet's class and methods, and the `sends` line has an `<inlet>:<selector>` entry per proxy method). `onebang` "
      "passes one bang: a `bang`, a float, a symbol, a list or any other message into its left inlet sends a bang from the left "
      "outlet when it is open, closing it, and from the right outlet when it is closed; `bang1` opens it and `stop` closes it, and "
      "a nonzero creation float starts it open. Its right inlet is a proxy whose class has only an `anything` method, which opens "
      "it: a message into it is a call of `anything` with the message's selector, which the queue does not lower for a C external "
      "(it carries floats only), so a patch that sends into that inlet is refused at build time, naming the class. Every inlet of "
      "`pak`, the left one too, is a `pak-inlet` proxy: a float or a symbol stores into its atom and a list from its atom on, a "
      "`set` stores without sending, and every other message sends the whole list from the one outlet (`c:list2` with no creation "
      "argument, whose two atoms are then integers: a float is truncated); its constructor allocates the stored and the sent list "
      "and the proxies (`getbytes`, `heap_ctor`). `pak` makes one inlet per creation argument (two with none) and sends lists "
      "of as many atoms, so its descriptor is a `variadic table` of the probed vectors (none, `1 2` and `1 2 3`): pdlang lowers "
      "an instance whose row has the lets of its `inlets` / `outlets` lines (`[pak]`, `[pak 1 2]`) and refuses any other by "
      "name (`[pak 1 2 3]`'s three inlets, an argument count no row has). %s" % (
          "Both lower in libpd and pdlang mode, but for `onebang`'s right inlet. Into `onebang`'s left inlet a bang, a "
          "float, `bang1`, `stop`, a constant `symbol <name>` and a constant message of a selector it has no method for "
          "(`foo 1 2`, a bare `foo`) build: its descriptor's `symatoms symbol=0 anything=0` line (format 15, from the "
          "manifest's `symatoms onebang`) admits a name at atom 0 of the `symbol` and `anything` slots, whose probes the "
          "generator measured sending only bangs and taking no heap (rows `p384a_onebang_sym`, `p384b_onebang_any`). A "
          "symbol made at run time (a `makefilename` output through a `symbol $1` message) stays refused "
          "(`p384c_onebang_refused_runsym`), as a symbol into any other class of this library does."
          if len(low) == len(NINTH_BATCH)
          else "Of the ninth batch, %s lower in libpd and pdlang mode." % name_list(low) if low
          else "None of the ninth batch is lowered yet."))
    a("")
    control_table(a, NINTH_BATCH, descs, by_class)
    a("")
    descs = {c: read_desc(c) for c in TENTH_BATCH}
    low = [c for c in lowered_classes() if c in TENTH_BATCH]
    a("### Tenth batch")
    a("")
    a("The table readers: audio classes that read a Pd table their creation atoms name, admitted by the census with the table "
      "calls the runtime serves over the patch's tables (`TABLE_CALLS`: `pd_findbyclass` of `garray_class`, "
      "`garray_getfloatwords`, and `garray_usedindsp` and `garray_redraw`, which do nothing; and `cybuf_bug`'s `fprintf` to "
      "`stderr`) for a class `manifest.txt` lists under `tables`, whose descriptor has the line `tables creation`. `index~`, "
      "`lookup~`, `buffir~` and `wave~` find the table through the shared `cybuf.c` (vendored as `src/shared/signal/cybuf.c`, "
      "a `shared` source of the library), `cycle~` by its own calls. Each reads channel 1 of the table it names, `<name>` or "
      "`0-<name>` when there is none, which pdlang registers when the patch has it (an `#X array` or a `table`, its saved "
      "points), and refuses by name a name no table of the patch has, a table something writes at run time and a message "
      "that names another table (`set` into `lookup~` or `wave~`; `buffir~`'s and `cycle~`'s `set`, which take a symbol and "
      "floats, and `cycle~`'s `buffer` and `setall`, are refused as every symbol message into a C external is). `wave~`'s "
      "third float is its channel count, one signal outlet per channel: its descriptor is a `variadic table` of the probed "
      "vectors (none, `t 0`, `t 0 7` and `t 0 7 2`), and pdlang refuses an instance with more than one outlet by name, and one "
      "whose atoms no row has (`@interp` and the other attributes after the floats). `buffir~`'s offset and size inlets and "
      "`lookup~`'s and `wave~`'s start and end inlets take the constructor's values (`inlet_scalars` `ctor`); `cycle~` "
      "allocates its cosine table in the constructor (`heap_ctor`). %s In `index~`, %s." % (
          "Of the tenth batch, %s lower in libpd and pdlang mode." % name_list(low) if low
          else "None of the tenth batch is lowered yet.", md(INDEX_WHY)))
    a("")
    batch_table(a, TENTH_BATCH, descs, by_class)
    a("")
    a("Considered and left out of the second to fourth batches:")
    a("")
    a("| Class | Source file | Reason |")
    a("|---|---|---|")
    for c, why in sorted(LEFT_OUT):
        a("| `%s` | `%s` | %s |" % (md(c), by_class[c][1], md(why)))
    a("")
    a("## Admitted classes by kind")
    for k in KINDS:
        sel = sorted((r for r in rows if r[2] == "admitted" and r[4] == k), key=lambda r: (r[0], r[1]))
        a("")
        a("### %s (%d)" % (k, len(sel)))
        a("")
        a("| Class | Source file |")
        a("|---|---|")
        for r in sel:
            a("| `%s` | `%s` |" % (md(r[0]), r[1]))
    a("")
    a("## Refused classes by category")
    a("")
    a("Each refused class has the diagnostic shown (`diagnostic()` in `census/ext_census.py`).")
    for n in cats:
        sel = sorted((r for r in refused if r[2] == n), key=lambda r: (r[0], r[1]))
        a("")
        a("### %s (%d)" % (n, len(sel)))
        a("")
        a("| Class | First symbol | Diagnostic |")
        a("|---|---|---|")
        for r in sel:
            a("| `%s` | %s | %s |" % (md(r[0]), "`%s`" % r[3] if r[3] else "", md(diagnostic(r[0], r[2], r[3]))))
    unm = [r for r in rows if r[2] == "unmapped"]
    if unm:
        a("")
        a("### not mapped to a file (%d)" % len(unm))
        a("")
        a("| Class | Diagnostic |")
        a("|---|---|")
        for r in unm:
            a("| `%s` | %s |" % (md(r[0]), md(diagnostic(r[0], r[2], r[3]))))
    a("")
    a("## Regenerating")
    a("")
    a("The census needs Pd's source and the cyclone checkout, which the CI image does not mount, so it runs on the host "
      "(`python3 -I`, host `cc`), outside the gates. `$PD` is the path `sh tests/tools/pd_src.sh` prints, `$CYCLONE` the "
      "`pd-cyclone` checkout at commit `%s`, `$OUT` a scratch directory." % commit)
    a("")
    a("```sh")
    a("python3 -I census/ext_census.py coverage $PD $CYCLONE $OUT")
    a("python3 -I census/ext_census.py rule census/testdata/library-objects-cyclone.tsv $OUT/cov_files.tsv $CYCLONE --list")
    a("python3 -I census/ext_census.py tiers census/testdata/library-objects-cyclone.tsv $OUT/cov_files.tsv $CYCLONE --list")
    a("python3 -I census/ext_census.py table census/testdata/library-objects-cyclone.tsv $OUT/cov_files.tsv $CYCLONE")
    a("python3 -I census/ext_census.py result census/testdata/library-objects-cyclone.tsv $OUT/cov_files.tsv $CYCLONE -o $OUT/%s-%s.tsv"
      % (LIBRARY, commit))
    a("python3 -I census/ext_census.py check $PD $CYCLONE      # recompute and diff against the committed table")
    a("python3 -I census/ext_census.py doc -o docs/EXTERNALS.md")
    a("```")
    a("")
    a("The inventory file is the header and the `%s` rows of the 2026-11-12 library inventory "
      "(`git show 35ea9b65:harness/evidence/libinv-2026-11-12/library-objects.tsv`), made with "
      "`python3 census/ext_census.py inventory FULL.tsv -o census/testdata/library-objects-cyclone.tsv`." % LIBRARY)
    a("")
    return "\n".join(L)


# ---------------------------------------------------------------- command line

def work_dir(arg):
    if arg:
        os.makedirs(arg, exist_ok=True)
        return arg, False
    return tempfile.mkdtemp(prefix="ext_census_", dir=os.environ.get("SCRATCH_DIR") or None), True


def cmd_check(args, out):
    table, commit = (args.table, os.path.basename(args.table)[len(LIBRARY) + 1:-len(".tsv")]) if args.table else committed_table()
    if not args.no_commit_check:
        head = subprocess.run(["git", "-C", args.libroot, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
        if not head.startswith(commit):
            print("FAIL %s is at commit %s, the table is for %s" % (args.libroot, head[:12] or "(not a git checkout)", commit),
                  file=out)
            return 1
    work, own = work_dir(args.work)
    try:
        coverage(args.pdsrc, args.libroot, work)
        census = Census(args.inventory or INVENTORY, os.path.join(work, "cov_files.tsv"), args.libroot)
        got = census.results()
    finally:
        if own:
            shutil.rmtree(work, ignore_errors=True)
    want = read_results(table)
    by_outcome, by_kind, files = totals(got)
    print("recomputed %d classes: %s; %d admitted files; kinds %s" % (
        len(got), dict(by_outcome), len(files), dict(by_kind)), file=out)
    if got == want:
        print("OK %s matches %s" % (commit, os.path.relpath(table, ROOT)), file=out)
        return 0
    for ln in difflib.unified_diff(["\t".join(r) for r in want], ["\t".join(r) for r in got], "committed", "recomputed", lineterm=""):
        print(ln, file=out)
    print("FAIL the recomputed table differs from %s" % os.path.relpath(table, ROOT), file=out)
    return 1


def cmd_doc(args, out):
    table, commit = (args.table, os.path.basename(args.table)[len(LIBRARY) + 1:-len(".tsv")]) if args.table else committed_table()
    text = render_doc(read_results(table), commit, args.inventory or INVENTORY)
    if args.check:
        path = args.output or DOC
        have = open(path, encoding="utf-8").read() if os.path.exists(path) else None
        if have == text:
            print("OK %s is current" % os.path.relpath(path, ROOT), file=out)
            return 0
        print("FAIL %s differs from `ext_census.py doc`; regenerate it" % os.path.relpath(path, ROOT), file=out)
        return 1
    if args.output:
        with open(args.output, "w", encoding="utf-8") as f:
            f.write(text)
    else:
        out.write(text)
    return 0


def cmd_inventory(args, out):
    keep = []
    for i, ln in enumerate(open(args.full, encoding="utf-8")):
        if i == 0 or ln.split("\t")[0] == LIBRARY:
            keep.append(ln)
    text = "".join(keep)
    if args.output:
        with open(args.output, "w", encoding="utf-8") as f:
            f.write(text)
    else:
        out.write(text)
    return 0


def parser():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("coverage", help="compile the class sources, write OUTDIR/cov_files.tsv")
    p.add_argument("pdsrc")
    p.add_argument("libroot")
    p.add_argument("outdir")
    p.add_argument("--libm-ok", action="store_true", help="accepted for the spike's command line; libm symbols are never a refusal")
    for name, helptext in (("rule", "the admitted / refused counts"), ("tiers", "classes admitted per runtime tier"),
                           ("table", "Pd API calls of the admitted files"), ("result", "the per-class table")):
        p = sub.add_parser(name, help=helptext)
        p.add_argument("inventory")
        p.add_argument("cov")
        p.add_argument("libroot")
        if name == "rule":
            p.add_argument("--list", action="store_true", help="print each class under its outcome")
        if name == "tiers":
            p.add_argument("--list", action="store_true", help="print tier 1's classes with their source files")
        if name == "table":
            p.add_argument("nm_five", nargs="?", default=NM_FIVE)
        if name == "result":
            p.add_argument("-o", "--output")
    p = sub.add_parser("check", help="recompute from the checkout and diff against the committed table")
    p.add_argument("pdsrc")
    p.add_argument("libroot")
    p.add_argument("--table")
    p.add_argument("--inventory")
    p.add_argument("--work", help="keep the compiled objects here")
    p.add_argument("--no-commit-check", action="store_true", help="do not require LIBROOT's git HEAD to be the table's commit")
    p = sub.add_parser("doc", help="docs/EXTERNALS.md from the committed table")
    p.add_argument("--check", action="store_true")
    p.add_argument("--table")
    p.add_argument("--inventory")
    p.add_argument("-o", "--output")
    p = sub.add_parser("inventory", help="header and library rows of the full inventory")
    p.add_argument("full")
    p.add_argument("-o", "--output")
    return ap


def main(argv=None, out=None):
    out = out or sys.stdout
    args = parser().parse_args(argv)
    if args.cmd == "coverage":
        rows = coverage(args.pdsrc, args.libroot, args.outdir)
        print("files %d; compiled %d" % (len(rows), sum(1 for r in rows if r[3] == "ok")), file=out)
        return 0
    if args.cmd in ("rule", "tiers", "table", "result"):
        census = Census(args.inventory, args.cov, args.libroot)
        if args.cmd == "rule":
            cmd_rule(census, args.list, out)
        elif args.cmd == "tiers":
            cmd_tiers(census, out, args.list)
        elif args.cmd == "table":
            cmd_table(census, args.nm_five, out)
        elif args.output:
            with open(args.output, "w", encoding="utf-8") as f:
                write_results(census.results(), f)
        else:
            write_results(census.results(), out)
        return 0
    return {"check": cmd_check, "doc": cmd_doc, "inventory": cmd_inventory}[args.cmd](args, out)


if __name__ == "__main__":
    sys.exit(main())
