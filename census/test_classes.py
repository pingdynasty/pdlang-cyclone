#!/usr/bin/env python3
"""Host test of this library's classes through pdlang's externals shim. Run inside pdlang's CI image, with PDLANG the
pdlang checkout whose shim, driver and generator it uses (`make check` runs it):

    PDLANG=<pdlang> SCRATCH_DIR=<dir> python3 census/test_classes.py

Each described class of src/ runs through pdlang's externals/shim/pdshim.c under its harness/ext_descgen_driver.c on an
input, and its output is compared with a value the class's own source defines; the `sends` the generator measures for a
control class are the ones its source makes. pdlang's own harness/test_ext_descgen.py tests the shim and the generator on
Pd's extra/ classes and synthetic ones. One PASS / FAIL line per case; exit 1 when any case fails."""
import math
import os
import struct
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
SHARED = os.path.join(ROOT, "src", "shared")
if not os.environ.get("PDLANG"):
    sys.exit("test_classes: set PDLANG to a pdlang checkout")
sys.path.insert(0, HERE)
sys.path.insert(1, os.path.join(os.environ["PDLANG"], "harness"))
import ext_census  # noqa: E402
import ext_descgen as g  # noqa: E402

TD = os.path.join(os.environ["PDLANG"], "harness", "testdata", "externals-desc")
fails = 0


def check(name, ok, detail=""):
    global fails
    print("%s %s%s" % ("PASS" if ok else "FAIL", name, "" if ok else " -- " + str(detail)))
    fails += 0 if ok else 1


def work_dir():
    d = os.path.join(g.scratch(), "test")
    os.makedirs(d, exist_ok=True)
    return d


_shim = []


def shim_obj():
    if not _shim:
        _shim.append(g.build_shim(work_dir()))
    return _shim[0]


def driver(tag, setup, src, flags=()):
    """Build the driver for one class at the given optimisation flags; returns the executable."""
    w = work_dir()
    ext = os.path.join(w, "t_%s.o" % tag)
    r = g.sh([g.cc(), "-w", "-I" + g.INCLUDE, "-I" + SHARED] + list(flags) + ["-c", src, "-o", ext])
    assert r.returncode == 0, r.stdout
    drv = os.path.join(w, "t_drv_%s.o" % tag)
    r = g.sh([g.cc(), "-std=c99", "-O1", "-I" + g.INCLUDE, "-DPDSHIM_DESCRIBE", "-DDRV_SETUPS=X(%s)" % setup, "-c", g.DRIVER, "-o", drv])
    assert r.returncode == 0, r.stdout
    exe = os.path.join(w, "t_exe_%s" % tag)
    r = g.sh([g.cc(), drv, ext, shim_obj(), "-lm", "-o", exe])
    assert r.returncode == 0, r.stdout
    return exe


def run(exe, script):
    return g.run_script(exe, script)


def src(rel):
    """A source path as pdlang's tree named it (`src/cyclone/x.c`, `src/pd/x.c`): this repository's src/, or pdlang's."""
    if rel.startswith("src/cyclone/"):
        return os.path.join(ROOT, "src", rel[len("src/cyclone/"):])
    return os.path.join(g.EXT, rel)


def floats(row):
    return [float(x) for x in row[3:]] if row[0] == "out" else [float(x) for x in row[5:]]


def test_avg():
    exe = driver("avg", "avg_tilde_setup", src("src/cyclone/avg.c"))
    rows = run(exe, ["setup", "new avg~", "in 0 0 ramp 0.5 0.01", "dsp 0", "tick 0 3", "msg 0 0 bang"])
    emits = [r for r in rows if r[0] == "emit"]
    check("avg~ bang after 3 ticks outputs the mean absolute value", len(emits) == 1 and abs(float(emits[0][5]) - 0.815) < 1e-4, emits)


def test_peakamp():
    exe = driver("peakamp", "peakamp_tilde_setup", src("src/cyclone/peakamp.c"))
    rows = run(exe, ["setup", "new peakamp~ 10", "in 0 0 ramp 0.5 0.01", "dsp 0", "tick 0 10", "describe 0"])
    emits = [r for r in rows if r[0] == "emit"]
    clocks = [r[1] for r in rows if r[0] == "d" and r[1].startswith("clocks ")]
    check("peakamp~ 10 fires its clock from perform and outputs the peak",
          bool(emits) and abs(float(emits[0][5]) - 1.13) < 1e-4 and clocks == ["clocks 1"], (emits, clocks))
    rows = run(exe, ["setup", "new peakamp~ 10", "in 0 0 ramp 0.5 0.01", "dsp 0", "tick 0 1", "msg 0 1 float 0", "tick 0 1"])
    check("peakamp~ ft1 inlet takes a float", any(r[0] == "msg" and r[1] == "ok" for r in rows), rows)


def test_choice():
    exe = driver("choice", "choice_setup", src("src/pd/choice.c"))
    vec = lambda k: " ".join("1" if i == k else "0" for i in range(10))
    rows = run(exe, ["setup", "new choice 0", "msg 0 0 add " + vec(0), "msg 0 0 add " + vec(1), "msg 0 0 list " + vec(1),
                     "msg 0 0 list " + vec(0), "msg 0 0 print"])
    emits = [float(r[5]) for r in rows if r[0] == "emit"]
    prints = [r for r in rows if r[0] == "post" and " age " in r[-1]]
    check("choice add and list select the stored template", emits == [1.0, 0.0], emits)
    check("choice print posts one line per template", len(prints) == 2, prints)
    # an arena that holds one template: the second add is refused, one post, no crash, state intact
    rows = run(exe, ["reset 48000 64 64", "setup", "new choice 0", "msg 0 0 add " + vec(0), "msg 0 0 add " + vec(1),
                     "msg 0 0 add " + vec(2), "msg 0 0 list " + vec(0)])
    msgs = [r[1] for r in rows if r[0] == "msg"]
    full = [r for r in rows if r[0] == "post" and "heap full" in r[-1]]
    emits = [float(r[5]) for r in rows if r[0] == "emit"]
    check("choice add beyond the heap is refused with one post and no crash", msgs == ["ok", "failed", "failed", "ok"] and len(full) == 1, (msgs, full))
    check("choice keeps its state after a refused add", emits == [0.0], emits)
    rows = run(exe, ["reset 48000 64 32", "setup", "new choice 0", "msg 0 0 add " + vec(0), "msg 0 0 list " + vec(0)])
    full = [r for r in rows if r[0] == "post" and "heap full" in r[-1]]
    emits = [float(r[5]) for r in rows if r[0] == "emit"]
    check("choice add larger than the whole heap is refused, no crash", len(full) == 1 and emits == [-1.0], (full, emits))


def lrshift_ref(inp, shift):
    n = len(inp)
    s = max(-n, min(n, shift))
    out = [0.0] * n
    if s >= 0:
        out[: n - s] = inp[s:]
    else:
        out[-s:] = inp[: n + s]
    return out


def test_lrshift():
    exe = driver("lrshift", "lrshift_tilde_setup", src("src/pd/lrshift~.c"))
    inp = [float(i + 1) for i in range(64)]
    for shift in (0, 1, 16, 63, 64, 100, -5, -64):
        rows = run(exe, ["setup", "new lrshift~ %d" % shift, "in 0 0 ramp 1 1", "dsp 0", "tick 0 1"])
        out = [floats(r) for r in rows if r[0] == "out"]
        check("lrshift~ %d equals the reference shift" % shift, len(out) == 1 and out[0] == lrshift_ref(inp, shift),
              (out[0][:6] if out else rows[:3]))


def ser(a, b):
    sig = sum(x * x for x in a)
    err = sum((x - y) ** 2 for x, y in zip(a, b))
    return float("inf") if err == 0 else 10 * math.log10(sig / err)


def test_bob():
    outs = {}
    for tag, flags in (("O2", ["-O2"]), ("fast", ["-O2", "-ffast-math"])):
        exe = driver("bob_" + tag, "bob_tilde_setup", src("src/pd/bob~.c"), flags)
        script = ["setup", "new bob~", "in 0 0 gen 0.3 0.05 0 12345 0.05", "in 0 1 gen 500 0.001 1000 0 0", "in 0 2 const 2",
                  "dsp 0", "tick 0 400 all"]
        rows = run(exe, script)
        outs[tag] = [v for r in rows if r[0] == "out" for v in floats(r)]
    a, b = outs["O2"], outs["fast"]
    rms = math.sqrt(sum(x * x for x in a) / max(1, len(a)))
    check("bob~ 25600 samples through the shim are non-trivial", len(a) == 25600 and rms > 1e-3, (len(a), rms))
    s = ser(a, b)
    check("bob~ -O2 vs -O2 -ffast-math: SER %s dB" % ("inf" if s == float("inf") else "%.1f" % s), s >= 120, s)


def f32(x):
    """x rounded to a float, as the shim's t_float holds it."""
    return struct.unpack("f", struct.pack("f", x))[0]


def block(rows, k=0):
    """The last block's samples of output k of instance 0."""
    out = [floats(r) for r in rows if r[0] == "out" and r[2] == str(k)]
    return out[-1] if out else []


def close(got, want, tol=1e-5):
    return len(got) == len(want) and all(abs(a - b) <= tol * max(1.0, abs(b)) for a, b in zip(got, want))


def cyc(tag, setup, name):
    return driver(tag, setup, src("src/cyclone/%s.c" % name))


def test_atodb():
    exe = cyc("atodb", "atodb_tilde_setup", "atodb")
    rows = run(exe, ["setup", "new atodb~", "in 0 0 list 1 0.1 0.5 0 2", "dsp 0", "tick 0 1"])
    want = [20 * math.log10(f32(x)) for x in (1, 0.1, 0.5)] + [-999.0, 20 * math.log10(2)] + [-999.0] * 59
    check("atodb~ is 20 log10 of the amplitude, floored at -999 (a zero sample)", close(block(rows), want, 1e-5), block(rows)[:6])


def test_dbtoa():
    exe = cyc("dbtoa", "dbtoa_tilde_setup", "dbtoa")
    rows = run(exe, ["setup", "new dbtoa~", "in 0 0 list -20 0 6 20 -120", "dsp 0", "tick 0 1"])
    want = [10 ** (f32(x) / 20) for x in (-20, 0, 6, 20, -120)] + [1.0] * 59
    check("dbtoa~ is 10 ^ (dB / 20); a zero sample is unity", close(block(rows), want, 1e-5), block(rows)[:6])


def test_delta():
    exe = cyc("delta", "delta_tilde_setup", "delta")
    rows = run(exe, ["setup", "new delta~", "in 0 0 ramp 1 1", "dsp 0", "tick 0 1"])
    check("delta~ is the sample difference, the first against zero", block(rows) == [1.0] * 64, block(rows)[:4])
    rows = run(exe, ["setup", "new delta~", "in 0 0 ramp 1 1", "dsp 0", "tick 0 2"])
    check("delta~ keeps its last sample across blocks (1 - 64 at the second block's start)",
          block(rows) == [-63.0] + [1.0] * 63, block(rows)[:4])


def test_phasewrap():
    exe = cyc("phasewrap", "phasewrap_tilde_setup", "phasewrap")
    xs = [0.5, 4.0, 7.0, -4.0, 1000.0, -3.0]
    rows = run(exe, ["setup", "new phasewrap~", "in 0 0 list " + " ".join(repr(x) for x in xs), "dsp 0", "tick 0 1"])
    want = [x - 2 * math.pi * round(x / (2 * math.pi)) for x in xs] + [0.0] * 58
    check("phasewrap~ wraps the phase into [-pi, pi]", close(block(rows), want, 1e-4), block(rows)[:6])


def test_trunc():
    exe = cyc("trunc", "trunc_tilde_setup", "trunc")
    rows = run(exe, ["setup", "new trunc~", "in 0 0 list -2.7 2.7 0.5 -0.5 3 -9.99", "dsp 0", "tick 0 1"])
    check("trunc~ drops the fraction towards zero", block(rows)[:6] == [-2.0, 2.0, 0.0, 0.0, 3.0, -9.0], block(rows)[:6])


def test_click():
    # click~ writes into sp[0], its signal inlet's vector, not sp[1]: it works in place, as Pd runs it with an unconnected inlet
    exe = cyc("click", "click_tilde_setup", "click")
    rows = run(exe, ["setup", "new click~", "dsp 0 inplace", "tick 0 1", "msg 0 0 bang", "tick 0 1"])
    check("click~ outputs a unit impulse on bang and silence before", block(rows) == [1.0] + [0.0] * 63, block(rows)[:4])
    rows = run(exe, ["setup", "new click~ 1 0.5 0.25", "dsp 0 inplace", "msg 0 0 bang", "tick 0 1"])
    check("click~ 1 0.5 0.25 plays its samples on bang", block(rows) == [1.0, 0.5, 0.25] + [0.0] * 61, block(rows)[:5])
    rows = run(exe, ["setup", "new click~", "dsp 0 inplace", "msg 0 0 set 0.5 0.75", "msg 0 0 bang", "tick 0 1"])
    check("click~ set replaces the samples a bang plays", block(rows)[:4] == [0.5, 0.75, 0.0, 0.0], block(rows)[:4])


def test_zerox():
    exe = cyc("zerox", "zerox_tilde_setup", "zerox")
    # sign (1 when negative) of 1 2 -1 -1 3 4 -5 0 ...: 0 0 1 1 0 0 1 0: a hit at each change, so at 2, 4, 6 and 7
    rows = run(exe, ["setup", "new zerox~", "in 0 0 list 1 2 -1 -1 3 4 -5", "dsp 0", "tick 0 1"])
    hits = [0.0] * 64
    for i in (2, 4, 6, 7):
        hits[i] = 1.0
    check("zerox~ marks each sign change on its second outlet", block(rows, 1) == hits, block(rows, 1)[:9])
    check("zerox~ counts the changes of the block on its first outlet", block(rows, 0) == [4.0] * 64, block(rows, 0)[:3])
    rows = run(exe, ["setup", "new zerox~ 0.5", "in 0 0 list -1 1", "dsp 0", "tick 0 1"])
    check("zerox~ 0.5 outputs its volume at a hit (-1 first hits)", block(rows, 1)[:3] == [0.5, 0.5, 0.0], block(rows, 1)[:3])


def slide_ref(x, div, n):
    """The first n samples of slide~ div div on the constant input x: the step y += (x - y) / div."""
    y, out = 0.0, []
    for _ in range(n):
        y = y + (x - y) / div
        out.append(y)
    return out


def test_slide():
    exe = cyc("slide", "slide_tilde_setup", "slide")
    rows = run(exe, ["setup", "new slide~ 4 4", "in 0 0 const 1", "dsp 0", "tick 0 1"])
    check("slide~ 4 4 approaches a step as y += (x - y) / 4", close(block(rows), slide_ref(1.0, 4, 64), 1e-5), block(rows)[:4])
    rows = run(exe, ["setup", "new slide~", "in 0 0 const 1", "dsp 0", "tick 0 1"])
    check("slide~ with no slide follows the input", block(rows) == [1.0] * 64, block(rows)[:3])


def test_rampsmooth():
    exe = cyc("rampsmooth", "rampsmooth_tilde_setup", "rampsmooth")
    rows = run(exe, ["setup", "new rampsmooth~ 4 4", "in 0 0 const 1", "dsp 0", "tick 0 1"])
    check("rampsmooth~ 4 4 reaches a step in four samples", block(rows) == [0.25, 0.5, 0.75, 1.0] + [1.0] * 60, block(rows)[:6])
    rows = run(exe, ["setup", "new rampsmooth~", "in 0 0 const 1", "dsp 0", "tick 0 1"])
    check("rampsmooth~ with no ramp follows the input", block(rows) == [1.0] * 64, block(rows)[:3])


def test_change():
    exe = cyc("change", "change_tilde_setup", "change")
    # the sign of each step against the previous sample (the first against zero); the rest of the block is zero, a step down at 8
    rows = run(exe, ["setup", "new change~", "in 0 0 list 0 1 1 0.5 0.5 -1 -1 2", "dsp 0", "tick 0 1"])
    check("change~ outputs +1 / -1 / 0 for a rise / fall / no change", block(rows)[:10] == [0, 1, 0, -1, 0, -1, 0, 1, -1, 0],
          block(rows)[:10])
    rows = run(exe, ["setup", "new change~", "msg 0 0 float 0.5", "in 0 0 list 0.5 0.75 0.25", "dsp 0", "tick 0 1"])
    check("change~ takes its first comparison value from a float message", block(rows)[:4] == [0, 1, -1, -1], block(rows)[:4])


def test_mstosamps():
    exe = cyc("mstosamps", "mstosamps_tilde_setup", "mstosamps")
    rows = run(exe, ["setup", "new mstosamps~", "in 0 0 list 1 0.5 10 -2", "dsp 0", "tick 0 1"])
    check("mstosamps~ scales milliseconds by the sample rate in kHz (48)", close(block(rows)[:5], [48, 24, 480, -96, 0]), block(rows)[:5])
    rows = run(exe, ["setup", "new mstosamps~", "msg 0 0 float 2.5"])
    emits = [r for r in rows if r[0] == "emit"]
    check("mstosamps~ float message goes out of the control outlet, scaled", len(emits) == 1 and emits[0][2] == "1"
          and abs(float(emits[0][5]) - 120) < 1e-4, emits)


def test_sampstoms():
    exe = cyc("sampstoms", "sampstoms_tilde_setup", "sampstoms")
    k = 1000 / 48000
    rows = run(exe, ["setup", "new sampstoms~", "in 0 0 list 48 480 -96", "dsp 0", "tick 0 1"])
    check("sampstoms~ converts samples to milliseconds at the sample rate", close(block(rows)[:4], [48 * k, 480 * k, -96 * k, 0]),
          block(rows)[:4])
    rows = run(exe, ["setup", "new sampstoms~", "msg 0 0 float 960"])
    emits = [r for r in rows if r[0] == "emit"]
    check("sampstoms~ float message goes out of the control outlet, converted", len(emits) == 1 and emits[0][2] == "1"
          and abs(float(emits[0][5]) - 20) < 1e-4, emits)


def test_count():
    exe = cyc("count", "count_tilde_setup", "count")
    rows = run(exe, ["setup", "new count~", "in 0 0 zero", "dsp 0", "tick 0 1"])
    check("count~ is idle (outputs its minimum) until it is started", block(rows) == [0.0] * 64, block(rows)[:4])
    rows = run(exe, ["setup", "new count~", "in 0 0 zero", "dsp 0", "msg 0 0 bang", "tick 0 2"])
    check("count~ counts up from the minimum on bang, continuing over blocks", block(rows) == [float(i) for i in range(64, 128)],
          block(rows)[:4])
    rows = run(exe, ["setup", "new count~ 2 5", "in 0 0 zero", "dsp 0", "msg 0 0 bang", "tick 0 1"])
    check("count~ 2 5 counts 2 3 4 and wraps", block(rows)[:8] == [2, 3, 4, 2, 3, 4, 2, 3], block(rows)[:8])
    rows = run(exe, ["setup", "new count~", "in 0 0 list 0 0 1 1 0 0", "dsp 0", "tick 0 1"])
    check("count~ is started by a signal that turns non-zero and stopped when it returns to zero",
          block(rows)[:7] == [0, 0, 0, 1, 0, 0, 0], block(rows)[:7])
    rows = run(exe, ["setup", "new count~", "in 0 0 zero", "dsp 0", "msg 0 0 float 10", "tick 0 1"])
    check("count~ float message starts counting from that value", block(rows)[:3] == [10, 11, 12], block(rows)[:3])


# The third batch: each class reads its second (and third) inlet as a signal, so the test feeds every inlet a signal, whatever the
# constructor gave it as its scalar (`test_inlet_scalars` covers that value).
IN_A = [-3.0, -1.5, -0.5, 0.0, 0.5, 1.5, 3.0, 7.0]
IN_B = [2.0, -2.0, 0.5, 0.0, 3.0, -1.5, 0.0, 2.0]


def feed(k, v):
    """The `in 0 K` command: a list is the block's first samples (the rest zero), a number a constant."""
    return "in 0 %d list %s" % (k, " ".join(repr(x) for x in v)) if isinstance(v, list) else "in 0 %d const %r" % (k, v)


def third(tag, setup, name, cls, ins, ticks=1):
    """Create `cls` (name: its vendored source) with every inlet fed from `ins`, run `ticks` blocks; returns every block's output."""
    exe = cyc(tag, setup, name)
    rows = run(exe, ["setup", "new " + cls] + [feed(k, v) for k, v in enumerate(ins)] + ["dsp 0", "tick 0 %d all" % ticks])
    return [floats(r) for r in rows if r[0] == "out"]


def padded(v, n=64):
    return [f32(x) for x in v] + [0.0] * (n - len(v))


def pow_ref(f1, f2):
    """Pow~: the second inlet's value raised to the first's; 0 for 0 to a negative power and a negative base to a fraction."""
    if (f2 == 0 and f1 < 0) or (f2 < 0 and f1 - int(f1) != 0):
        return 0.0
    return math.pow(f2, f1)


BINARY = [
    ("rdiv~", "rdiv", lambda f1, f2: 0.0 if f1 == 0 else f2 / f1, "divides the second inlet by the first, 0 for a zero divisor"),
    ("maximum~", "maximum", max, "is the larger of its two inputs"),
    ("minimum~", "minimum", min, "is the smaller of its two inputs"),
    ("Pow~", "pow", pow_ref, "raises its second input to its first"),
    ("rminus~", "rminus", lambda f1, f2: f2 - f1, "subtracts its first input from its second"),
    ("modulo~", "modulo", lambda f1, f2: 0.0 if f2 == 0 else math.fmod(f1, f2), "is the remainder of its first input by its second"),
]


def test_binary_third_batch():
    for cls, name, f, what in BINARY:
        out = third("t3_" + name, "%s_tilde_setup" % cls.replace("~", ""), name, cls, [IN_A, IN_B])
        a, b = padded(IN_A), padded(IN_B)
        check("%s %s" % (cls, what), len(out) == 1 and close(out[0], [f(x, y) for x, y in zip(a, b)], 1e-5), out[:1] and out[0][:8])


def test_clip():
    out = third("t3_clip", "Clip_tilde_setup", "clip", "Clip~", [IN_A, -1.0, 1.0])
    want = [-1.0 if x < -1 else 1.0 if x > 1 else x for x in padded(IN_A)]
    check("Clip~ limits its input to the bounds of its second and third inlets", len(out) == 1 and close(out[0], want), out[:1] and out[0][:8])


def test_thresh():
    ins = [0.0, 0.2, 0.6, 1.2, 0.8, 0.4, 0.1, -0.5, 1.5, 0.9]
    out = third("t3_thresh", "thresh_tilde_setup", "thresh", "thresh~", [ins, 0.3, 1.0])
    lo, hi, last, want = f32(0.3), 1.0, 0.0, []
    for x in padded(ins):
        last = float(x > lo and (x >= hi or last != 0))
        want.append(last)
    check("thresh~ is a Schmitt trigger: high from the high threshold until the input falls to the low one",
          len(out) == 1 and out[0] == want and out[0][:10] == [0, 0, 0, 1, 1, 1, 0, 0, 1, 1], out[:1] and out[0][:10])


def test_downsamp():
    out = third("t3_downsamp", "downsamp_tilde_setup", "downsamp", "downsamp~", [[float(i + 1) for i in range(64)], 4.0], ticks=2)
    ramp, phase, last, want = [float(i + 1) for i in range(64)], 0.0, 0.0, []
    for _ in range(2):
        blk = []
        for x in ramp:
            if phase >= 1.0:
                last = x
            blk.append(last)
            phase = math.fmod(phase, 1.0) + 0.25
        want.append(blk)
    check("downsamp~ holds every fourth input sample, the phase continuing over blocks", out == want and out[0][:6] == [0, 0, 0, 0, 5, 5],
          out and out[0][:6])


def test_degrade():
    ramp = [f32(-0.9 + 0.03 * i) for i in range(64)]
    out = third("t3_degrade", "degrade_tilde_setup", "degrade", "degrade~", [ramp, 0.5, 3.0])
    steps, phase, last, want = 4.0, 0.0, 0.0, []
    for x in ramp:
        q = int(x * steps) / steps
        q = q if x > 0 else q - 1 / steps
        if phase >= 1.0:
            last = q
        want.append(last)
        phase = math.fmod(phase, 1.0) + 0.5
    check("degrade~ quantises to 3 bits and holds each sample for two (ratio 0.5)", len(out) == 1 and close(out[0], want),
          out[:1] and (out[0][:6], want[:6]))


def synin_source():
    """A synthetic class whose constructor sends every kind of message to its own inlets: a signal inlet (the idiom of
    cyclone's maximum~), a float inlet and a list inlet made with inlet_new, and to itself."""
    return r'''
#include "m_pd.h"
static t_class *synin_class;
typedef struct _synin { t_object x_obj; t_inlet *x_sig, *x_ctl, *x_lst; t_float x_main, x_ctlsum; int x_nlist; } t_synin;
static void synin_float(t_synin *x, t_floatarg f) { x->x_main += f; }
static void synin_ft1(t_synin *x, t_floatarg f) { x->x_ctlsum += f; }
static void synin_lst1(t_synin *x, t_symbol *s, int argc, t_atom *argv) { (void)s; (void)argv; x->x_nlist += argc; }
static void synin_bang(t_synin *x)
{
    outlet_float(x->x_obj.ob_outlet, x->x_main);
    outlet_float(x->x_obj.ob_outlet, x->x_ctlsum);
    outlet_float(x->x_obj.ob_outlet, (t_float)x->x_nlist);
}
static void *synin_new(void)
{
    t_synin *x = (t_synin *)pd_new(synin_class);
    t_atom a[3];
    SETFLOAT(a, 1);
    SETFLOAT(a + 1, 2);
    SETFLOAT(a + 2, 3);
    outlet_new(&x->x_obj, &s_float);
    x->x_sig = inlet_new(&x->x_obj, &x->x_obj.ob_pd, &s_signal, &s_signal);
    pd_float((t_pd *)x->x_sig, 1);
    pd_bang((t_pd *)x->x_sig);
    pd_symbol((t_pd *)x->x_sig, gensym("a"));
    pd_list((t_pd *)x->x_sig, &s_list, 3, a);
    x->x_ctl = inlet_new(&x->x_obj, &x->x_obj.ob_pd, &s_float, gensym("ft1"));
    pd_float((t_pd *)x->x_ctl, 2.5);
    pd_float((t_pd *)x->x_ctl, 4);
    x->x_lst = inlet_new(&x->x_obj, &x->x_obj.ob_pd, &s_list, gensym("lst1"));
    pd_list((t_pd *)x->x_lst, &s_list, 3, a);
    pd_float((t_pd *)x, 7);
    return x;
}
void synin_setup(void)
{
    synin_class = class_new(gensym("synin"), (t_newmethod)synin_new, 0, sizeof(t_synin), 0, 0);
    class_addbang(synin_class, synin_bang);
    class_addfloat(synin_class, synin_float);
    class_addmethod(synin_class, (t_method)synin_ft1, gensym("ft1"), A_FLOAT, 0);
    class_addmethod(synin_class, (t_method)synin_lst1, gensym("lst1"), A_GIMME, 0);
}
'''


def test_inlet_calls(shim=None):
    """`pd_float`, `pd_bang`, `pd_symbol` and `pd_list` on an inlet are that inlet receiving the message: a signal inlet drops
    it, a float or list inlet forwards it to its method, and an object gets its own method. `shim` is another pdshim.c, for the
    check that the test fails on the one before the inlet case."""
    w = work_dir()
    path = os.path.join(w, "synin.c")
    with open(path, "w") as f:
        f.write(synin_source())
    ext = os.path.join(w, "t_synin.o")
    r = g.sh([g.cc(), "-w", "-I" + g.INCLUDE, "-c", path, "-o", ext])
    assert r.returncode == 0, r.stdout
    drv = os.path.join(w, "t_drv_synin.o")
    r = g.sh([g.cc(), "-std=c99", "-O1", "-I" + g.INCLUDE, "-DPDSHIM_DESCRIBE", "-DDRV_SETUPS=X(synin_setup)", "-c", g.DRIVER, "-o", drv])
    assert r.returncode == 0, r.stdout
    obj = shim_obj()
    if shim:
        obj = os.path.join(w, "t_shim_other.o")
        r = g.sh([g.cc(), "-std=c99", "-O1", "-DPDSHIM_DESCRIBE", "-I" + g.INCLUDE, "-c", shim, "-o", obj])
        assert r.returncode == 0, r.stdout
    exe = os.path.join(w, "t_exe_synin")
    r = g.sh([g.cc(), drv, ext, obj, "-lm", "-o", exe])
    assert r.returncode == 0, r.stdout
    try:
        rows = run(exe, ["setup", "new synin", "msg 0 0 bang"])
    except g.Refused as e:
        check("an inlet receives pd_float, pd_bang, pd_symbol and pd_list from its own object's constructor", False, e)
        return
    emits = [float(r[5]) for r in rows if r[0] == "emit"]
    posts = [r for r in rows if r[0] == "post"]
    check("an inlet receives pd_float, pd_bang, pd_symbol and pd_list from its own object's constructor, no crash and no post",
          any(r[0] == "new" and r[1].startswith("inst=") for r in rows) and not posts, rows)
    check("a float and a list sent to an inlet reach its method, an object's own float method runs, a signal inlet drops them",
          emits == [7.0, 6.5, 3.0], emits)


# A synthetic class with two signal inlets after its main one whose constructor runs `body` (the creation argument(s) arrive as `f`
# for A_DEFFLOAT, as `argc` / `argv` for A_GIMME); its perform copies the main input.
SCALAR_CLASS = r'''
#include "m_pd.h"
static t_class *%(n)s_class;
typedef struct _%(n)s { t_object x_obj; t_inlet *x_a, *x_b; } t_%(n)s;
static t_int *%(n)s_perform(t_int *w)
{
    int n = (int)w[1];
    t_float *in = (t_float *)w[2], *out = (t_float *)w[3];
    while (n--) *out++ = *in++;
    return w + 4;
}
static void %(n)s_dsp(t_%(n)s *x, t_signal **sp) { dsp_add(%(n)s_perform, 3, sp[0]->s_n, sp[0]->s_vec, sp[3]->s_vec); }
static void *%(n)s_new(%(params)s)
{
    t_%(n)s *x = (t_%(n)s *)pd_new(%(n)s_class);
    x->x_a = inlet_new(&x->x_obj, &x->x_obj.ob_pd, &s_signal, &s_signal);
    x->x_b = inlet_new(&x->x_obj, &x->x_obj.ob_pd, &s_signal, &s_signal);
    outlet_new(&x->x_obj, &s_signal);
    %(body)s
    return x;
}
void %(n)s_setup(void)
{
    %(n)s_class = class_new(gensym("%(n)s"), (t_newmethod)%(n)s_new, 0, sizeof(t_%(n)s), 0, %(types)s);
    class_addmethod(%(n)s_class, nullfn, gensym("signal"), 0);
    class_addmethod(%(n)s_class, (t_method)%(n)s_dsp, gensym("dsp"), A_CANT, 0);
}
'''
DEF = ("t_floatarg f", "A_DEFFLOAT, 0")
GIMME = ("t_symbol *s, int argc, t_atom *argv", "A_GIMME, 0")
A, B = "(t_pd *)x->x_a", "(t_pd *)x->x_b"


def scalar_class(name, ctor, body):
    """Describe a synthetic class through the generator's bring-your-own path; -> (exit code, its output)."""
    path = os.path.join(work_dir(), name + ".c")
    with open(path, "w") as f:
        f.write(SCALAR_CLASS % dict(n=name, params=ctor[0], types=ctor[1], body=body))
    r = gen_text(name, ["--class", name, "--setup", name + "_setup", "--src", path])
    return r.returncode, r.stdout


def scalars_line(out):
    lines = [ln for ln in out.splitlines() if ln.startswith("inlet_scalars")]
    return lines[0].split(None, 1)[1] if lines else None


def test_inlet_scalars():
    """The shim keeps the float `pd_float` gives a signal inlet, and the generator derives which creation argument each is."""
    cases = [
        ("an argument that goes to inlet 1", "synsc_a", DEF, "pd_float(%s, f);" % A, "1=arg0:0"),
        ("an argument per inlet, in the other order, with defaults", "synsc_b", GIMME,
         "pd_float(%s, argc > 1 ? atom_getfloat(argv + 1) : 7); pd_float(%s, argc > 0 ? atom_getfloat(argv) : 9);" % (A, B),
         "1=arg1:7 2=arg0:9"),
        ("an argument the class ignores for a constant", "synsc_c", DEF, "(void)f; pd_float(%s, 1.5);" % A, "1=const:1.5"),
        ("an argument the class ignores and no value at all", "synsc_d", DEF, "(void)f;", None),
        ("a lower bound the constructor applies", "synsc_f", DEF, "pd_float(%s, f < 0 ? 0 : f);" % A, "1=arg0:0:min0"),
        ("the fourth and fifth arguments (`scale~` takes five)", "synsc_g", GIMME,
         "pd_float(%s, argc > 3 ? atom_getfloat(argv + 3) : 2); pd_float(%s, argc > 4 ? atom_getfloat(argv + 4) : 3);" % (A, B),
         "1=arg3:2 2=arg4:3"),
    ]
    for what, name, ctor, body, want in cases:
        rc, out = scalar_class(name, ctor, body)
        check("inlet_scalars of %s: %s" % (what, want), rc == 0 and scalars_line(out) == want, (rc, out))
    rc, out = scalar_class("synsc_e", DEF, "pd_float(%s, f * 2);" % A)
    check("a value that is neither an argument nor a constant is refused, naming the inlet",
          rc == 1 and "externals: synsc_e: refused: signal inlet 1 gets a scalar that is neither a creation argument nor a constant" in out,
          (rc, out))
    # the shim's description holds the float a signal inlet received, per inlet; a class that sends none has no line
    exe = cyc("maximum_sc", "maximum_tilde_setup", "maximum")
    rows = run(exe, ["setup", "new maximum~ 5", "describe 0"])
    check("the shim describes the scalar of a signal inlet the constructor gave a float", ["inlet_scalar 1 5"] == [
        r[1] for r in rows if r[0] == "d" and r[1].startswith("inlet_scalar")], rows)
    rows = run(cyc("atodb_sc", "atodb_tilde_setup", "atodb"), ["setup", "new atodb~", "describe 0"])
    check("a class that gives no inlet a float has no inlet_scalar line", not [r for r in rows if "inlet_scalar" in " ".join(r)], rows)
    # the driver feeds an unconnected inlet its scalar, and an `in` line replaces it
    rows = run(exe, ["setup", "new maximum~ 5", "dsp 0", "tick 0 1"])
    check("maximum~ 5 with its second inlet unconnected compares with 5", block(rows) == [5.0] * 64, block(rows)[:4])
    rows = run(exe, ["setup", "new maximum~", "dsp 0", "tick 0 1"])
    check("maximum~ with no argument compares with 0", block(rows) == [0.0] * 64, block(rows)[:4])
    rows = run(exe, ["setup", "new maximum~ 5", "in 0 1 const 2", "dsp 0", "tick 0 1"])
    check("an input fed to the second inlet replaces the scalar", block(rows) == [2.0] * 64, block(rows)[:4])


# The fourth batch: the classes with a message of their own beside the signal inlets. Every class creates, runs and outputs finite
# samples on its default arguments; deltaclip~, round~ and pong~ are checked against a value their own source defines.
FOURTH = [
    # class, vendored file stem, creation text, inlets, outlets
    ("overdrive~", "overdrive", "overdrive~", "ss", "s"), ("phaseshift~", "phaseshift", "phaseshift~ 100 0.5", "sss", "s"),
    ("deltaclip~", "deltaclip", "deltaclip~ -1 1", "sss", "s"), ("lores~", "lores", "lores~ 100 0.5", "sss", "s"),
    ("reson~", "reson", "reson~ 1 100 0.5", "ssss", "s"), ("round~", "round", "round~ 2", "ss", "s"),
    ("onepole~", "onepole", "onepole~ 100", "ss", "s"), ("triangle~", "triangle", "triangle~ 0.5", "ss", "s"),
    ("cross~", "cross", "cross~ 100", "ss", "ss"), ("trapezoid~", "trapezoid", "trapezoid~ 0.2 0.8", "sss", "s"),
    ("scale~", "scale", "scale~ 0 127 0 1 1", "ssssss", "s"), ("svf~", "svf", "svf~ 100 0.5", "sss", "ssss"),
    ("pong~", "pong", "pong~ 1 -1 1", "sss", "s"),
]


def test_fourth_batch_runs():
    ec = ext_census
    check("fourth batch: the classes here are the census's fourth batch, in its order", [c[0] for c in FOURTH] == ec.FOURTH_BATCH,
          [c[0] for c in FOURTH])
    for cls, stem, text, ins, outs in FOURTH:
        d = ec.read_desc(cls)
        check("%s: descriptor lets are %s -> %s, group (b), no clock, no allocation" % (cls, ins, outs),
              d["inlets"].replace(" ", "") == ins and d["outlets"].replace(" ", "") == outs and ec.batch_group(d) == "b"
              and d["clocks"] == "0" and d["heap_ctor"] == "const 0" and d["heap_msg"] == "0" and d["alloc_in_perform"] == "no",
              (d["inlets"], d["outlets"]))
        exe = cyc("t4_" + stem, "%s_tilde_setup" % stem, stem)
        rows = run(exe, ["setup", "new " + text, "in 0 0 gen 0.5 0.1 0 777 0.25", "dsp 0", "tick 0 2 all"])
        outs_rows = [r for r in rows if r[0] == "out"]
        vals = [x for r in outs_rows for x in floats(r)]
        check("%s: creates, runs two blocks and gives %d finite outlet(s) of 64 samples" % (cls, len(outs)),
              len(outs_rows) == 2 * len(outs) and all(len(floats(r)) == 64 for r in outs_rows)
              and all(math.isfinite(x) for x in vals), outs_rows[:1])
    # a `scale~` / `pong~` style class built with one argument fewer than its inlets takes the rest from its defaults
    rows = run(cyc("t4_overdrive0", "overdrive_tilde_setup", "overdrive"), ["setup", "new overdrive~", "describe 0"])
    check("overdrive~: its extra inlet holds the default drive the constructor gave it",
          [r[1] for r in rows if r[0] == "d" and r[1].startswith("inlet_scalar")] == ["inlet_scalar 1 0"],
          [r[1] for r in rows if r[0] == "d" and r[1].startswith("inlet_scalar")])


def test_deltaclip():
    out = third("t4_deltaclip", "deltaclip_tilde_setup", "deltaclip", "deltaclip~", [IN_A, -1.0, 1.0])
    last, want = 0.0, []
    for x in padded(IN_A):
        delta = x - last
        x = last - 1.0 if delta < -1.0 else last + 1.0 if delta > 1.0 else x
        want.append(x)
        last = x
    check("deltaclip~ limits each step of its input to the bounds of its second and third inlets", len(out) == 1 and close(out[0], want),
          out[:1] and (out[0][:8], want[:8]))


def test_round():
    ins = [0.4, 0.6, 1.4, 1.6, -0.4, -0.6, 2.5, 3.0]
    near = third("t4_round", "round_tilde_setup", "round", "round~", [ins, 0.5])
    check("round~ rounds to the nearest multiple of its second inlet", len(near) == 1 and close(near[0], [0.5 * round(x / 0.5) for x in padded(ins)]),
          near[:1] and near[0][:8])
    exe = cyc("t4_round_t", "round_tilde_setup", "round")
    rows = run(exe, ["setup", "new round~", feed(0, ins), feed(1, 2.0), "msg 0 0 nearest 0", "dsp 0", "tick 0 1 all"])
    out = [floats(r) for r in rows if r[0] == "out"]
    check("round~ truncates toward zero after `nearest 0`", len(out) == 1 and close(out[0], [2.0 * int(x / 2.0) for x in padded(ins)]),
          out[:1] and out[0][:8])


def pong_ref(x, lo, hi, mode):
    """The source's `pong_tilde_ponger` (mode 0 fold, 1 wrap, 2 clip, else none) with the bounds already ordered."""
    rng = hi - lo
    if lo <= x < hi:
        return x
    if lo == hi:
        return lo
    if mode == 0:
        if x < lo:
            diff, mag = lo - x, int((lo - x) / rng)
            diff -= mag * rng
            return diff + lo if mag % 2 == 0 else hi - diff
        diff, mag = x - hi, int((x - hi) / rng)
        diff -= mag * rng
        return hi - diff if mag % 2 == 0 else diff + lo
    if mode == 1:
        if x < lo:
            while x < lo:
                x += rng
            return x
        return math.fmod(x - lo, rng) + lo
    return (lo if x < lo else hi) if mode == 2 else x


def test_pong():
    for mode, name in ((0, "folds"), (1, "wraps"), (2, "clips"), (3, "leaves")):
        out = third("t4_pong", "pong_tilde_setup", "pong", "pong~ %d" % mode, [IN_A, -1.0, 2.0])
        want = [pong_ref(x, -1.0, 2.0, mode) for x in padded(IN_A)]
        check("pong~ %d %s an input outside [-1, 2) as its source's ponger does" % (mode, name),
              len(out) == 1 and close(out[0], want), out[:1] and (out[0][:8], want[:8]))
    exe = cyc("t4_pong_m", "pong_tilde_setup", "pong")
    rows = run(exe, ["setup", "new pong~ 3", feed(0, IN_A), feed(1, -1.0), feed(2, 2.0), "msg 0 0 mode clip", "dsp 0", "tick 0 1 all"])
    out = [floats(r) for r in rows if r[0] == "out"]
    check("pong~ `mode clip` changes the mode of a running object", len(out) == 1 and close(out[0], [pong_ref(x, -1.0, 2.0, 2) for x in padded(IN_A)]),
          out[:1] and out[0][:8])


def ctl(stem):
    """The driver of a vendored cyclone control class (externals/src/cyclone/control/<stem>.c, setup `<stem>_setup`)."""
    return driver("t5_" + stem, "%s_setup" % stem, src("src/cyclone/control/%s.c" % stem))


def calls(rows):
    """The messages each `msg` line of a script made: one list of (outlet, selector, floats) per call, in call order."""
    out, cur = [], []
    for r in rows:
        if r[0] == "emit":
            cur.append((int(r[2]), r[4], [float(x) for x in r[5:]]))
        elif r[0] == "msg":
            out.append(cur)
            cur = []
    return out


def same(got, want, tol=1e-6):
    """got and want are lists of (outlet, selector, floats) alike up to a relative tolerance."""
    return len(got) == len(want) and all(
        g[0] == w[0] and g[1] == w[1] and close(g[2], w[2], tol) for g, w in zip(got, want))


# The fifth batch: control classes. Each is run through the shim under the driver on messages whose results its own source defines
# (the C library function applied in single precision, the arithmetic of the class), and every call's messages are counted.
UNARY = [("atanh", math.atanh, 0.5, 0.25), ("asinh", math.asinh, 0.5, 1.5), ("acosh", math.acosh, 2.0, 3.0),
         ("acos", math.acos, 0.5, 0.25), ("asin", math.asin, 0.5, 0.25), ("cosh", math.cosh, 0.5, 1.5), ("sinh", math.sinh, 0.5, 1.5)]


def test_control_unary():
    for stem, fn, arg, x in UNARY:
        exe = ctl(stem)
        rows = run(exe, ["setup", "new %s %s" % (stem, arg), "msg 0 0 bang", "msg 0 0 float %s" % x, "msg 0 0 bang"])
        got = calls(rows)
        stored = f32(fn(f32(arg)))
        want = [[(0, "float", [stored])], [(0, "float", [f32(fn(f32(x)))])], [(0, "float", [f32(fn(f32(x)))])]]
        if stem == "acosh":
            # its bang applies the function to the stored value again (the other classes' bang sends the stored value)
            want = [[(0, "float", [f32(fn(stored))])], want[1], [(0, "float", [f32(fn(want[1][0][2][0]))])]]
        check("%s: bang sends the function of its creation argument (`acosh`: of the stored value), float the function of the input, "
              "then bang repeats it; one float from outlet 0 per call" % stem,
              len(got) == 3 and all(same(g, w) for g, w in zip(got, want)), got)
    rows = run(ctl("atanh"), ["setup", "new atanh", "msg 0 0 bang"])
    check("atanh: without a creation argument bang sends 0", calls(rows) == [[(0, "float", [0.0])]], calls(rows))


def test_control_rdiv_rminus():
    rows = run(ctl("rdiv"), ["setup", "new rdiv 2", "msg 0 0 bang", "msg 0 0 float 4", "msg 0 1 float 8", "msg 0 0 bang", "msg 0 0 float 0"])
    got = calls(rows)
    check("rdiv: the right inlet starts as the creation argument; float divides it by the input, a right-inlet float replaces it, "
          "an input of 0 gives 0", len(got) == 5 and got == [[(0, "float", [0.0])], [(0, "float", [0.5])], [], [(0, "float", [2.0])],
                                                            [(0, "float", [0.0])]], got)
    rows = run(ctl("rminus"), ["setup", "new rminus 2", "msg 0 0 bang", "msg 0 0 float 5", "msg 0 1 float 10", "msg 0 0 bang"])
    got = calls(rows)
    check("rminus: the right inlet starts as the creation argument; float subtracts the input from it, a right-inlet float replaces it",
          got == [[(0, "float", [2.0])], [(0, "float", [-3.0])], [], [(0, "float", [5.0])]], got)


def test_control_pairs():
    rows = run(ctl("poltocar"), ["setup", "new poltocar", "msg 0 1 float 0.5", "msg 0 0 float 2", "msg 0 0 bang"])
    got = calls(rows)
    want = [(1, "float", [f32(2 * math.sin(f32(0.5)))]), (0, "float", [f32(2 * math.cos(f32(0.5)))])]
    check("poltocar: the right inlet is the phase; float and bang send sine of it times the amplitude from outlet 1, then cosine from "
          "outlet 0 (two messages per call)", len(got) == 3 and got[0] == [] and same(got[1], want) and same(got[2], want), got)
    rows = run(ctl("cartopol"), ["setup", "new cartopol", "msg 0 1 float 3", "msg 0 0 float 4", "msg 0 0 bang"])
    got = calls(rows)
    want = [(1, "float", [f32(math.atan2(3, 4))]), (0, "float", [5.0])]
    check("cartopol: the right inlet is the imaginary part; float and bang send the angle from outlet 1, then the magnitude from "
          "outlet 0 (two messages per call)", len(got) == 3 and got[0] == [] and same(got[1], want) and same(got[2], want), got)


def test_control_mean():
    rows = run(ctl("mean"), ["setup", "new mean", "msg 0 0 float 2", "msg 0 0 float 4", "msg 0 0 list 1 2 3", "msg 0 0 bang",
                             "msg 0 0 list", "msg 0 0 clear", "msg 0 0 bang"])
    got = calls(rows)
    pair = lambda n, m: [(1, "float", [float(n)]), (0, "float", [float(m)])]
    check("mean: float accumulates, list restarts the mean over its floats, bang repeats it, an empty list is a bang, clear zeroes it; "
          "the count is sent first, from outlet 1, then the mean from outlet 0 (two messages per call, none for clear)",
          got == [pair(1, 2), pair(2, 3), pair(3, 2), pair(3, 2), pair(3, 2), [], pair(0, 0)], got)


def test_control_sixth_descriptors():
    ec = ext_census
    shape = {"linedrive": ("cc", "c"), "maximum": ("cc", "cc"), "minimum": ("cc", "cc"), "split": ("ccc", "cc"), "xbendout": ("cc", "c"),
             "xbendout2": ("ccc", "c"), "xnoteout": ("cccc", "c"), "peak": ("cc", "ccc"), "trough": ("cc", "ccc"), "accum": ("ccc", "c"),
             "flush": ("cc", "cc"), "midiflush": ("c", "c")}
    check("sixth batch: the descriptors' let kinds are the ones the sources create", set(shape) == set(ec.SIXTH_BATCH) and all(
        g.kinds(ec.read_desc(c)["inlets"]) == i and g.kinds(ec.read_desc(c)["outlets"]) == o for c, (i, o) in shape.items()),
          {c: (ec.read_desc(c)["inlets"], ec.read_desc(c)["outlets"]) for c in shape})
    # the messages per call the doc states bounds what the runs above sent: equal where the class reaches it, `split` (one of two
    # outlets per call) below it, and passed by the classes it states no bound for
    most = {c: max(len(x) for x in SIXTH_CALLS[c]) for c in ec.SIXTH_BATCH}
    bound = {c: ec.messages_per_call(ec.read_desc(c)) for c in ec.SIXTH_BATCH}
    check("sixth batch: the most messages one call sent is the doc's messages per call (`split`: one of its two outlets; `flush` and "
          "`midiflush`: unbounded, more than their outlets)",
          all(most[c] == bound[c] for c in ec.SIXTH_BATCH if bound[c] is not None and c != "split") and most["split"] == 1
          and bound["split"] == 2 and bound["flush"] is None and bound["midiflush"] is None
          and most["flush"] > len(ec.read_desc("flush")["outlets"].split())
          and most["midiflush"] > len(ec.read_desc("midiflush")["outlets"].split()), (most, bound))


def test_control_descriptors():
    ec = ext_census
    shape = {c: (i, o) for c, i, o in (
        [(c, "c", "c:float") for c in ("atanh", "asinh", "acosh", "acos", "asin", "cosh", "sinh")]
        + [(c, "c c:float", "c:float") for c in ("rdiv", "rminus")]
        + [(c, "c c:float", "c:float c:float") for c in ("poltocar", "cartopol")] + [("mean", "c", "c:float c:float")])}
    check("control batch: the descriptors' lets are the ones the sources create", all(
        ec.read_desc(c)["inlets"] == i and ec.read_desc(c)["outlets"] == o for c, (i, o) in shape.items()) and set(shape) == set(ec.FIFTH_BATCH),
          {c: (ec.read_desc(c)["inlets"], ec.read_desc(c)["outlets"]) for c in shape})
    # the messages per call the doc states is the most one call sends: measured on `bang` and `float` of each class
    exes = {c: ctl(c) for c in ec.FIFTH_BATCH}
    most = {}
    for c, exe in exes.items():
        rows = run(exe, ["setup", "new %s" % c, "msg 0 0 bang", "msg 0 0 float 0.5", "msg 0 0 float 1.5"])
        most[c] = max(len(x) for x in calls(rows))
    check("control batch: the most messages one `bang` or `float` call sends is the descriptor's outlet count",
          all(most[c] == ec.messages_per_call(ec.read_desc(c)) for c in ec.FIFTH_BATCH), most)


# The sixth batch: control classes again. Each is run through the shim under the driver on messages whose results its own source
# defines; `SIXTH_CALLS` keeps every call's messages so the descriptor test can compare them with the messages per call the doc states.
SIXTH_CALLS = {}


def fl(outlet, *values):
    """One float message from `outlet`, as `calls` lists it."""
    return (outlet, "float", [float(v) for v in values])


def sixth(stem, script, want, why):
    """Run the class under the driver on `script`; each call of it (one per `msg` line) sends the messages of the same position in `want`."""
    got = calls(run(ctl(stem), script))
    SIXTH_CALLS.setdefault(stem, []).extend(got)
    check("%s: %s" % (stem, why), len(got) == len(want) and all(same(a, b) for a, b in zip(got, want)), got)


def test_control_sixth():
    # linedrive 10 20 1.5 5: a list [value delay] from outlet 0; clipped at the maximum input, exponential below it
    expo = lambda f: f32(20 * math.exp(f32(f32(f - 10) * f32(math.log(1.5)))))
    lst = lambda v, d: [(0, "list", [v, d])]
    sixth("linedrive", ["setup", "new linedrive 10 20 1.5 5", "msg 0 0 float 12", "msg 0 0 float -12", "msg 0 0 float 5", "msg 0 0 float -5",
                        "msg 0 0 float 0", "msg 0 1 float 7", "msg 0 0 float 5"],
          [lst(20, 5), lst(-20, 5), lst(expo(5), 5), lst(-expo(5), 5), lst(0, 5), [], lst(expo(5), 7)],
          "float sends the list [value delay], clipped to the maximum output beyond the maximum input, exponential inside it, 0 at 0; "
          "the right inlet replaces the delay (one list per float, none for the right inlet)")
    sixth("linedrive", ["setup", "new linedrive 10 20 1 5", "msg 0 0 float 5", "msg 0 0 float 12"], [lst(10, 5), lst(20, 5)],
          "a curve of 1 is linear: half the maximum input gives half the maximum output")
    # maximum 3 and minimum 3: the index (outlet 1) then the extreme (outlet 0), the test value at the right inlet
    pair = lambda i, v: [fl(1, i), fl(0, v)]
    sixth("maximum", ["setup", "new maximum 3", "msg 0 0 float 5", "msg 0 0 float 2", "msg 0 0 bang", "msg 0 0 list 1 7 4", "msg 0 0 float 5",
                      "msg 0 0 list", "msg 0 1 float 100", "msg 0 0 float 50"],
          [pair(0, 5), pair(1, 3), pair(1, 3), pair(1, 7), pair(0, 5), pair(0, 5), [], pair(1, 100)],
          "float sends the index (0 when it beats the test value, else 1) from outlet 1 then the larger from outlet 0; bang repeats; a "
          "list sends its largest and index and keeps the second largest as the test value; an empty list is a bang; the right inlet "
          "sets the test value")
    sixth("minimum", ["setup", "new minimum 3", "msg 0 0 float 5", "msg 0 0 float 2", "msg 0 0 bang", "msg 0 0 list 5 1 4", "msg 0 0 float 2",
                      "msg 0 0 list", "msg 0 1 float -100", "msg 0 0 float -50"],
          [pair(1, 3), pair(0, 2), pair(0, 2), pair(1, 1), pair(0, 2), pair(0, 2), [], pair(1, -100)],
          "float sends the index (0 when it is below the test value, else 1) from outlet 1 then the smaller from outlet 0; bang repeats; "
          "a list sends its smallest and index and keeps the second smallest as the test value; an empty list is a bang; the right "
          "inlet sets the test value")
    # split 1 5: an integer of the input from outlet 0 inside the bounds, from outlet 1 outside
    sixth("split", ["setup", "new split 1 5", "msg 0 0 float 3.5", "msg 0 0 float 5", "msg 0 0 float 7.5", "msg 0 0 float 0.5",
                    "msg 0 1 float 0", "msg 0 0 float 0.5", "msg 0 2 float 10", "msg 0 0 float 7.5", "msg 0 0 bang"],
          [[fl(0, 3)], [fl(0, 5)], [fl(1, 7)], [fl(1, 0)], [], [fl(0, 0)], [], [fl(0, 7)], []],
          "float sends its integer part from outlet 0 inside the bounds (included), else from outlet 1; the right inlets replace the "
          "bounds; one message per call (a bang is not a method)")
    sixth("split", ["setup", "new split 5 1", "msg 0 0 float 3", "msg 0 0 float 0"], [[fl(0, 3)], [fl(1, 0)]],
          "the creation bounds are ordered whichever way they are given")
    # xbendout 2: a pitch-bend message of three bytes from its one outlet, the channel at the right inlet
    sixth("xbendout", ["setup", "new xbendout 2", "msg 0 0 bang", "msg 0 0 float 16383", "msg 0 0 float 16384", "msg 0 0 float -1",
                       "msg 0 1 float 3", "msg 0 0 float 1", "msg 0 1 float 0", "msg 0 0 bang"],
          [[fl(0, 225), fl(0, 0), fl(0, 64)], [fl(0, 225), fl(0, 127), fl(0, 127)], [], [], [], [fl(0, 226), fl(0, 1), fl(0, 0)], [], []],
          "bang sends the stored bend (8192) as the status 224 + channel - 1, the low then the high seven bits; float stores and sends "
          "a bend in 0..16383 and sends nothing outside it; the right inlet is the channel, 0 sends nothing (three messages per call)")
    sixth("xbendout", ["setup", "new xbendout", "msg 0 0 bang"], [[fl(0, 224), fl(0, 0), fl(0, 64)]],
          "without a creation argument the channel is 1")
    sixth("xbendout2", ["setup", "new xbendout2 2", "msg 0 0 bang", "msg 0 0 float 100", "msg 0 1 float 5", "msg 0 0 bang", "msg 0 0 float 128",
                        "msg 0 1 float 200", "msg 0 0 float 100"],
          [[fl(0, 225), fl(0, 0), fl(0, 64)], [fl(0, 225), fl(0, 0), fl(0, 100)], [], [fl(0, 225), fl(0, 5), fl(0, 100)], [], [], []],
          "the left inlet is the high seven bits and the right inlet the low ones, sent low first; a value above 127 in either sends "
          "nothing (three messages per call)")
    sixth("xnoteout", ["setup", "new xnoteout 2", "msg 0 0 bang", "msg 0 0 float 60", "msg 0 1 float 100", "msg 0 2 float 1", "msg 0 0 bang",
                       "msg 0 0 float 128", "msg 0 3 float 0", "msg 0 0 float 60"],
          [[], [fl(0, 129), fl(0, 60), fl(0, 0)], [], [], [fl(0, 145), fl(0, 60), fl(0, 100)], [], [], []],
          "a note-off (status 128 + channel - 1) with the pitch and velocity 0 first, then a note-on (144 +) once the flag inlet is 1 "
          "and the velocity 100; bang repeats the pitch (none before one); a pitch above 127 or channel 0 sends nothing (three "
          "messages per call)")
    # peak 3 and trough 3: the stored value at outlet 0, and a flag pair at outlets 1 and 2
    new, same_ = [fl(2, 0), fl(1, 1)], [fl(2, 1), fl(1, 0)]
    sixth("peak", ["setup", "new peak 3", "msg 0 0 bang", "msg 0 0 float 5", "msg 0 0 float 4", "msg 0 0 bang", "msg 0 1 float 1",
                   "msg 0 0 float 2"],
          [[fl(0, 3)], new + [fl(0, 5)], same_, [fl(0, 5)], new + [fl(0, 1)], new + [fl(0, 2)]],
          "float above the stored value stores and sends it from outlet 0 with 0 then 1 from outlets 2 and 1; any other float sends 1 "
          "then 0 from outlets 2 and 1 only; bang sends the stored value; the ft1 inlet stores and sends it the same way (up to "
          "three messages per call)")
    sixth("peak", ["setup", "new peak", "msg 0 0 float 0", "msg 0 0 float 0.5"], [same_, new + [fl(0, 0.5)]],
          "without a creation argument the stored value is 0")
    sixth("trough", ["setup", "new trough 3", "msg 0 0 bang", "msg 0 0 float 1", "msg 0 0 float 2", "msg 0 0 bang", "msg 0 1 float 9",
                     "msg 0 0 float 10"],
          [[fl(0, 3)], new + [fl(0, 1)], same_, [fl(0, 1)], new + [fl(0, 9)], same_],
          "float below the stored value stores and sends it from outlet 0 with 0 then 1 from outlets 2 and 1; any other float sends 1 "
          "then 0 from outlets 2 and 1 only; bang sends the stored value; the ft1 inlet stores and sends it the same way (up to "
          "three messages per call)")
    sixth("trough", ["setup", "new trough", "msg 0 0 float 128", "msg 0 0 float 127"], [same_, new + [fl(0, 127)]],
          "without a creation argument the stored value is 128")
    # accum 5: a running total; the inlets ft1 (add) and ft2 (multiply) and the message `set` send nothing
    sixth("accum", ["setup", "new accum 5", "msg 0 0 bang", "msg 0 0 float 2", "msg 0 1 float 3", "msg 0 2 float 4", "msg 0 0 bang",
                    "msg 0 0 set 7", "msg 0 0 bang"],
          [[fl(0, 5)], [fl(0, 2)], [], [], [fl(0, 20)], [], [fl(0, 7)]],
          "bang sends the total (the creation float), float sets it and sends it, ft1 adds and ft2 multiplies and `set` stores, each "
          "without a message")
    # flush: a note-on sends velocity (outlet 1) then pitch (outlet 0); bang ends every note held, two messages for each
    sixth("flush", ["setup", "new flush", "msg 0 0 float 60", "msg 0 1 float 100", "msg 0 0 float 60", "msg 0 0 float 62", "msg 0 0 float 128",
                    "msg 0 0 bang", "msg 0 0 bang", "msg 0 0 float 64", "msg 0 0 clear", "msg 0 0 bang"],
          [[fl(1, 0), fl(0, 60)], [], [fl(1, 100), fl(0, 60)], [fl(1, 100), fl(0, 62)], [],
           [fl(1, 0), fl(0, 60), fl(1, 0), fl(0, 62)], [], [fl(1, 100), fl(0, 64)], [], []],
          "float sends the velocity from outlet 1 then the pitch from outlet 0 (nothing from 128); bang sends a velocity 0 and the pitch "
          "for each note held, once, in pitch order; clear forgets them (two messages per held note)")
    sixth("flush", ["setup", "new flush", "msg 0 1 float 100"] + ["msg 0 0 float 60"] * 4 + ["msg 0 0 bang"], [[]] + [[fl(1, 100), fl(0, 60)]] * 4
          + [[fl(1, 0), fl(0, 60)] * 4], "a pitch held four times is ended four times by one bang (more messages than there are outlets)")
    # midiflush: forwards a byte from 0..255; bang ends every note on that was not ended, three messages each
    sixth("midiflush", ["setup", "new midiflush", "msg 0 0 float 144", "msg 0 0 float 60", "msg 0 0 float 100", "msg 0 0 float 145",
                        "msg 0 0 float 62", "msg 0 0 float 90", "msg 0 0 float 300", "msg 0 0 float -1", "msg 0 0 bang", "msg 0 0 bang"],
          [[fl(0, 144)], [fl(0, 60)], [fl(0, 100)], [fl(0, 145)], [fl(0, 62)], [fl(0, 90)], [], [],
           [fl(0, 144), fl(0, 60), fl(0, 0), fl(0, 145), fl(0, 62), fl(0, 0)], []],
          "float forwards a byte in 0..255 from its one outlet and tracks the notes on (status 144 + channel); bang sends a note on "
          "with velocity 0 for each note held, in channel and pitch order, once (three messages per held note)")
    sixth("midiflush", ["setup", "new midiflush", "msg 0 0 float 144", "msg 0 0 float 60", "msg 0 0 float 100", "msg 0 0 clear", "msg 0 0 bang"],
          [[fl(0, 144)], [fl(0, 60)], [fl(0, 100)], [], []], "clear forgets the notes held")


def test_control_scale():
    """The seventh batch: `scale`, run through the shim under the driver. A float or a list message goes out of `outlet_list` (the
    selector `list`), a bang before any message out of `outlet_float`, and a bang after one re-sends the stored list."""
    ls = lambda *v: [(0, "list", [float(x) for x in v])]
    sixth("scale", ["setup", "new scale 0 10 0 100", "msg 0 0 bang", "msg 0 0 float 5", "msg 0 0 bang", "msg 0 0 float 20", "msg 0 0 list 7",
                    "msg 0 0 list", "msg 0 4 float 200", "msg 0 0 bang", "msg 0 3 float 50", "msg 0 0 bang"],
          [[fl(0, 0)], ls(50), ls(50), ls(200), ls(70), ls(70), [], ls(140), [], ls(155)],
          "a bang before any input sends a float (the stored 0 scaled), a float sends a list of one, a bang after one scales the stored "
          "input again, an empty list is a bang, an input outside the range is not clipped, the right inlets 1..5 write the minimum "
          "input, maximum input, minimum output, maximum output and exponent (a write sends nothing)")
    sixth("scale", ["setup", "new scale", "msg 0 0 float 127", "msg 0 0 float 63.5", "msg 0 0 float 0"], [ls(1), ls(0.5), ls(0)],
          "no creation argument: the input range 0..127 maps to 0..1")
    sixth("scale", ["setup", "new scale 0 1 0 1 2", "msg 0 0 float 0.5", "msg 0 0 float -0.5", "msg 0 0 float 0", "msg 0 0 float 2"],
          [ls(0.25), ls(-0.25), ls(0), ls(4)],
          "an exponent of 2 raises the position in the input range to it, below the range's start its magnitude (the sign follows)")
    sixth("scale", ["setup", "new scale 0 1 0 1 -3", "msg 0 0 float 0.5", "msg 0 0 float 0", "msg 0 5 float 2", "msg 0 0 float 0.5",
                    "msg 0 5 float -1", "msg 0 0 float 0.5"],
          [ls(1), ls(0), [], ls(0.25), [], ls(1)],
          "an exponent below 0 (the creation argument, then the right inlet) is 0: every input past the start gives the whole output "
          "range, the start gives the minimum output")
    sixth("scale", ["setup", "new scale 0 1 1 0", "msg 0 0 float 0.25", "msg 0 0 float 1", "msg 0 0 float 0", "msg 0 5 float 2",
                    "msg 0 0 float 0.5", "msg 0 0 float -0.5"],
          [ls(0.75), ls(0), ls(1), [], ls(0.75), ls(1.25)],
          "a reversed output range runs the map backwards, linear and with an exponent")
    got = calls(run(ctl("scale"), ["setup", "new scale 5 5 0 1", "msg 0 0 float 5", "msg 0 0 float 6", "msg 0 0 float 4"]))
    check("scale: a degenerate input range divides by zero (NaN at the range's start, then infinities by the side of it), sent as lists",
          len(got) == 3 and all(len(c) == 1 and c[0][:2] == (0, "list") and len(c[0][2]) == 1 for c in got) and math.isnan(got[0][0][2][0])
          and got[1][0][2][0] == math.inf and got[2][0][2][0] == -math.inf, got)
    got = calls(run(ctl("scale"), ["setup", "new scale 0 1 0 1 2", "msg 0 0 classic 1", "msg 0 0 float 0.5", "msg 0 0 classic 0",
                                   "msg 0 0 float 0.5"]))
    classic = f32(math.exp(-1.0 * math.log(2.0)) * math.exp(0.5 * math.log(2.0)))
    check("scale: `classic 1` switches to the exponential formula (0.5 -> 2^-1 * 2^0.5 against 0.25), `classic 0` back; neither sends",
          len(got) == 4 and got[0] == [] and got[2] == [] and same(got[1], ls(classic)) and same(got[3], ls(0.25)), got)


def sends_of(name):
    """The `sends` line the generator writes for the committed class `name`, parsed: {selector: {outlet: count or None}}."""
    head, rows = g.read_manifest(os.path.join(ROOT, "manifest.txt"))
    m = rows[name]
    meta = dict(library=g.library_line(head["library"], head["commit"], m["up"], m["src"], m["licence"]))
    text = g.describe_class(name, m["setup"], m["src"], head["include"], m["vectors"], m["heap_msg"], meta, work_dir(), shim_obj())
    lines = [ln.split(None, 1)[1].strip() for ln in text.splitlines() if ln.split(None, 1)[0] == "sends"]
    assert len(lines) == 1, text
    return ext_census.parse_sends(lines[0])


def test_control_sends():
    # the most messages one call of each method sends from each outlet, measured on the shim (the source line of each count above one
    # is in the task report: `outlet_float` calls of `poltocar.c` 25-26 and 30-31, `mean.c` 29-30, `maximum.c` 38-39, 45-46 and 91-92,
    # `peak.c` 22-24 and 31-32, `xnoteout.c` 29-31, `flush.c` 47-48, `midiflush.c` 69-71)
    both = {0: 1, 1: 1}
    check("sends: poltocar sends from both outlets on a bang and on a float",
          sends_of("poltocar") == {"bang": both, "float": both}, sends_of("poltocar"))
    check("sends: mean sends the count and the mean on a bang, a float and a list; clear sends nothing",
          sends_of("mean") == {"bang": both, "float": both, "list": both, "clear": {}}, sends_of("mean"))
    check("sends: maximum sends the index and the maximum on a bang, a float and a list",
          sends_of("maximum") == {"bang": both, "float": both, "list": both}, sends_of("maximum"))
    three = {0: 1, 1: 1, 2: 1}
    check("sends: peak's bang sends the stored value; its float and its ft1 inlet send from all three outlets; ft1 is probed through its inlet",
          sends_of("peak") == {"bang": {0: 1}, "float": three, "ft1": three}, sends_of("peak"))
    check("sends: accum sends once on a bang and a float and nothing for ft1, ft2 and set",
          sends_of("accum") == {"bang": {0: 1}, "float": {0: 1}, "ft1": {}, "ft2": {}, "set": {}}, sends_of("accum"))
    check("sends: xnoteout sends a status byte, a pitch and a velocity (three) from its one outlet",
          sends_of("xnoteout") == {"bang": {0: 3}, "float": {0: 3}}, sends_of("xnoteout"))
    check("sends: flush's bang is unbounded (two per note held), its float sends the velocity and the pitch",
          sends_of("flush") == {"bang": {0: None, 1: None}, "float": both, "clear": {}}, sends_of("flush"))
    check("sends: midiflush's bang is unbounded, its float forwards one byte", sends_of("midiflush") == {
        "bang": {0: None}, "float": {0: 1}, "clear": {}}, sends_of("midiflush"))
    check("sends: split sends from one of its two outlets on each float, which the line gives as one per outlet",
          sends_of("split") == {"float": both}, sends_of("split"))
    one = {c: sends_of(c) for c in ("atanh", "rdiv", "linedrive")}
    check("sends: a one-outlet class keeps the key, one message per call", one == {
        "atanh": {"bang": {0: 1}, "float": {0: 1}}, "rdiv": {"bang": {0: 1}, "float": {0: 1}}, "linedrive": {"float": {0: 1}}}, one)
    # synthetic classes (written here): a list method that sends one float per element is unbounded, and a float to an inlet that is
    # not a method's that sends is refused
    head = '#include "m_pd.h"\nstatic t_class *%s_class;\ntypedef struct _%s { t_object x_obj; } t_%s;\n'
    path = os.path.join(work_dir(), "synlist.c")
    with open(path, "w") as f:
        f.write(head % (("synlist",) * 3) + 'static void *synlist_new(void) { t_synlist *x = (t_synlist *)pd_new(synlist_class); '
                'outlet_new(&x->x_obj, &s_float); return x; }\n'
                'static void synlist_list(t_synlist *x, t_symbol *s, int n, t_atom *a) { int i; for (i = 0; i < n; i++) '
                'outlet_float(x->x_obj.ob_outlet, atom_getfloat(a + i)); }\n'
                'static void synlist_bang(t_synlist *x) { outlet_float(x->x_obj.ob_outlet, 1); }\n'
                'void synlist_setup(void) { synlist_class = class_new(gensym("synlist"), (t_newmethod)synlist_new, 0, sizeof(t_synlist), 0, 0); '
                'class_addlist(synlist_class, synlist_list); class_addbang(synlist_class, synlist_bang); }\n')
    r = gen_text("synlist", ["--class", "synlist", "--setup", "synlist_setup", "--src", path])
    check("sends: a list method that sends one message per element is unbounded",
          r.returncode == 0 and "sends              bang=0:1 list=0:unbounded\n" in r.stdout, r.stdout)
    path = os.path.join(work_dir(), "synright.c")
    with open(path, "w") as f:
        f.write(head % (("synright",) * 3) + 'static void *synright_new(void) { t_synright *x = (t_synright *)pd_new(synright_class); '
                'outlet_new(&x->x_obj, &s_float); inlet_new(&x->x_obj, &x->x_obj.ob_pd, &s_float, &s_float); return x; }\n'
                'static void synright_float(t_synright *x, t_float f) { outlet_float(x->x_obj.ob_outlet, f); }\n'
                'void synright_setup(void) { synright_class = class_new(gensym("synright"), (t_newmethod)synright_new, 0, '
                'sizeof(t_synright), 0, 0); class_addfloat(synright_class, synright_float); }\n')
    r = gen_text("synright", ["--class", "synright", "--setup", "synright_setup", "--src", path])
    check("sends: a float to an inlet that is not a method's and sends is refused, naming the inlet and the outlet",
          r.returncode == 1 and "externals: synright: refused: a float to inlet 1 sends from outlet 0" in r.stdout, r.stdout)
    # a list outlet carries its length in the descriptor (`c:list<N>`): one constant of 2..64 atoms over every message probed
    check("list outlets: linedrive's outlet is `c:list2` and its sends line is unchanged",
          ext_census.read_desc("linedrive")["outlets"] == "c:list2" and sends_of("linedrive") == {"float": {0: 1}},
          ext_census.read_desc("linedrive")["outlets"])
    for stem, body, want in (
            ("synl3", "outlet_list(x->x_obj.ob_outlet, 0, 3, a)", "outlets            c:list3\n"),
            ("synl64", "outlet_list(x->x_obj.ob_outlet, 0, 64, a)", "outlets            c:list64\n"),
            ("synl65", "outlet_list(x->x_obj.ob_outlet, 0, 65, a)", "a list outlet whose length is 65 atoms"),
            ("synl1", "outlet_list(x->x_obj.ob_outlet, 0, 1, a)", "outlets            c:list1\n"),
            ("synl0", "outlet_list(x->x_obj.ob_outlet, 0, 0, a)", "a list outlet whose length is 0 atoms"),
            ("synlvar", "outlet_list(x->x_obj.ob_outlet, 0, f > 1 ? 3 : 2, a)", "a list outlet whose length is 2/3 atoms"),
            ("synlnone", "(void)a", "a list outlet whose length is never sent")):
        path = os.path.join(work_dir(), stem + ".c")
        with open(path, "w") as f:
            f.write(head % ((stem,) * 3) + 'static t_atom a[65];\n'
                    'static void *%s_new(void) { t_%s *x = (t_%s *)pd_new(%s_class); outlet_new(&x->x_obj, &s_list); return x; }\n'
                    'static void %s_float(t_%s *x, t_float f) { int i; for (i = 0; i < 65; i++) SETFLOAT(a + i, f); %s; (void)x; }\n'
                    'void %s_setup(void) { %s_class = class_new(gensym("%s"), (t_newmethod)%s_new, 0, sizeof(t_%s), 0, 0); '
                    'class_addfloat(%s_class, %s_float); }\n'
                    % ((stem,) * 4 + (stem, stem, body) + (stem,) * 7))
        r = gen_text(stem, ["--class", stem, "--setup", stem + "_setup", "--src", path])
        refused = want.startswith("a list")
        check("list outlets: a %s sends %s" % (stem, "refused, naming the class and the length" if refused else "its length in the token"),
              (r.returncode == 1 and "externals: %s: refused: outlet 0 is %s" % (stem, want) in r.stdout) if refused
              else (r.returncode == 0 and want in r.stdout), r.stdout)
    # an untyped outlet (`outlet_new(.., 0)`, the descriptor's `c:anything`) is `c:list1` when it sends one atom for every message of at
    # most one atom, and stays `c:anything` otherwise; a list of more atoms is no reason (`scale` sends as many as it got)
    check("untyped outlets: scale's outlet is `c:list1` and its sends line says one message per bang and per list",
          ext_census.read_desc("scale")["outlets"] == "c:list1" and sends_of("scale") == {"bang": {0: 1}, "list": {0: 1}, "classic": {}},
          ext_census.read_desc("scale")["outlets"])
    # a synthetic class has a `list` method (a bang is a list of one, an empty list one of one) whose body is given: `m` is the
    # number of atoms it got (at least 1), `held` set once a list of two or more came (a later call then sends two atoms)
    template = ('#include "m_pd.h"\nstatic t_class *STEM_class;\ntypedef struct _STEM { t_object x_obj; } t_STEM;\n'
                'static t_atom a[65];\nstatic int held;\n'
                'static void *STEM_new(void) { t_STEM *x = (t_STEM *)pd_new(STEM_class); outlet_new(&x->x_obj, 0); return x; }\n'
                'static void STEM_list(t_STEM *x, t_symbol *s, int n, t_atom *argv) { int i, m = n ? n : 1; '
                'for (i = 0; i < 65; i++) SETFLOAT(a + i, 1); BODY; (void)s; (void)argv; }\n'
                'static void STEM_bang(t_STEM *x) { STEM_list(x, &s_list, 1, a); }\n'
                'void STEM_setup(void) { STEM_class = class_new(gensym("STEM"), (t_newmethod)STEM_new, 0, sizeof(t_STEM), 0, 0); '
                'class_addbang(STEM_class, STEM_bang); class_addlist(STEM_class, STEM_list); }\n')
    out_list = lambda n: "outlet_list(x->x_obj.ob_outlet, 0, %s, a)" % n
    out_float = "outlet_float(x->x_obj.ob_outlet, 1)"
    for stem, body, want in (
            ("synu1", out_list("m"), "outlets            c:list1\n"),
            ("synu2", out_float, "outlets            c:list1\n"),
            ("synu3", out_list(2), "outlets            c:anything\n"),
            ("synu4", "if (m > 1) %s; else %s" % (out_list(2), out_float), "outlets            c:list1\n"),
            ("synu5", "if (m > 1) held = 1; if (held) %s; else %s" % (out_list(2), out_float), "outlets            c:list1\n"),
            ("synu6", "if (m > 1) %s; else %s" % (out_list(2), out_list(0)), "outlets            c:anything\n")):
        path = os.path.join(work_dir(), stem + ".c")
        with open(path, "w") as f:
            f.write(template.replace("STEM", stem).replace("BODY", body))
        r = gen_text(stem, ["--class", stem, "--setup", stem + "_setup", "--src", path])
        check("untyped outlets: %s -> %s" % (stem, want.split()[-1]), r.returncode == 0 and want in r.stdout, r.stdout)


def test_control_eighth():
    """The eighth batch: `listfunnel` and `midiformat`, run through the shim under the driver on messages whose results their own
    sources define (a symbol is left out: `calls` reads every atom as a float)."""
    ec = ext_census
    pair = lambda i, v: (0, "list", [float(i), float(v)])
    sixth("listfunnel", ["setup", "new listfunnel", "msg 0 0 float 7", "msg 0 0 list 1 2 3", "msg 0 0 list", "msg 0 0 offset 5",
                         "msg 0 0 float 7", "msg 0 0 list 4 5"],
          [[pair(0, 7)], [pair(0, 1), pair(1, 2), pair(2, 3)], [], [], [pair(5, 7)], [pair(5, 4), pair(6, 5)]],
          "a float or each atom of a list is sent as a two-atom list [index value], the index counting from the offset; an empty list "
          "sends nothing and `offset` sets the first index")
    sixth("listfunnel", ["setup", "new listfunnel 2", "msg 0 0 float 9"], [[pair(2, 9)]], "the creation float is the offset")
    mf = lambda *b: [(0, "float", [float(x)]) for x in b]
    sixth("midiformat", ["setup", "new midiformat", "msg 0 0 list 60 100", "msg 0 0 list 60", "msg 0 1 list 100 60", "msg 0 2 list 7 64",
                         "msg 0 3 float 5", "msg 0 4 float 9", "msg 0 5 float 100", "msg 0 5 float 200", "msg 0 5 float -4"],
          [mf(144, 60, 100), [], mf(160, 60, 100), mf(176, 64, 7), mf(192, 5), mf(208, 9), mf(224, 0, 100), mf(224, 0, 127),
           mf(224, 0, 0)],
          "a list of two sends a note on (pitch, velocity), a list of one sends nothing, `lst1` sends polyphonic aftertouch (key, "
          "touch), `lst2` a controller (number, value), `ft3` a program change, `ft4` channel pressure and `ft5` a pitch bend of "
          "a 0..127 value clipped to it, on channel 1")
    sixth("midiformat", ["setup", "new midiformat 3", "msg 0 0 list 60 100", "msg 0 6 float 2", "msg 0 0 list 60 100", "msg 0 6 float 0",
                         "msg 0 0 list 60 100"],
          [mf(146, 60, 100), [], mf(145, 60, 100), [], mf(144, 60, 100)],
          "the creation float is the channel (status 144 + channel - 1) and the right inlet replaces it, channel 0 being channel 1")
    sixth("midiformat", ["setup", "new midiformat @hires 1", "msg 0 0 float 0", "msg 0 5 float 0", "msg 0 5 float 1", "msg 0 5 float -1",
                         "msg 0 5 float 0.5"],
          [[], mf(224, 0, 64), mf(224, 127, 127), mf(224, 0, 0), mf(224, 0, 96)],
          "`@hires 1` reads a bend in [-1, 1) as 14 bits sent low then high, clipped to 0..16383")
    sixth("midiformat", ["setup", "new midiformat @hires 2", "msg 0 5 float 0", "msg 0 5 float -8192", "msg 0 5 float 8191",
                         "msg 0 5 float 9000", "msg 0 0 hires 0", "msg 0 5 float 50"],
          [mf(224, 0, 64), mf(224, 0, 0), mf(224, 127, 127), mf(224, 127, 127), [], mf(224, 0, 50)],
          "`@hires 2` reads a bend in [-8192, 8191], and the `hires` message changes the mode")
    check("eighth batch: the descriptors' let kinds are the ones the sources create",
          g.kinds(ec.read_desc("listfunnel")["inlets"]) == "c" and g.kinds(ec.read_desc("listfunnel")["outlets"]) == "c"
          and g.kinds(ec.read_desc("midiformat")["inlets"]) == "ccccccc"
          and g.kinds(ec.read_desc("midiformat")["outlets"]) == "c", (ec.read_desc("listfunnel"), ec.read_desc("midiformat")))
    most = {c: max(len(x) for x in SIXTH_CALLS[c]) for c in ec.EIGHTH_BATCH}
    bound = {c: ec.messages_per_call(ec.read_desc(c)) for c in ec.EIGHTH_BATCH}
    check("eighth batch: the most messages one call sent is `midiformat`'s three; `listfunnel`, which sends one list per atom, "
          "has no bound and sent more than its one outlet",
          most["midiformat"] == bound["midiformat"] == 3 and bound["listfunnel"] is None and most["listfunnel"] == 3, (most, bound))
    # synthetic classes (written here): an `anything` method and a list-typed inlet's method that send one float per argument are
    # unbounded (the probes carry a short and a long argument list through the method's own inlet)
    head = ('#include "m_pd.h"\nstatic t_class *STEM_class;\ntypedef struct _STEM { t_object x_obj; } t_STEM;\n'
            'static void *STEM_new(void) { t_STEM *x = (t_STEM *)pd_new(STEM_class); outlet_new(&x->x_obj, &s_float);%s return x; }\n'
            'static void STEM_each(t_STEM *x, t_symbol *s, int n, t_atom *a) { int i; outlet_float(x->x_obj.ob_outlet, 1); '
            'for (i = 0; i < n; i++) outlet_float(x->x_obj.ob_outlet, atom_getfloat(a + i)); (void)s; }\n')
    for stem, extra, add, want in (
            ("synany", "", "class_addanything(STEM_class, STEM_each);", "sends              anything=0:unbounded\n"),
            ("synlst", " inlet_new(&x->x_obj, &x->x_obj.ob_pd, &s_list, gensym(\"lst1\"));",
             "class_addmethod(STEM_class, (t_method)STEM_each, gensym(\"lst1\"), A_GIMME, 0);", "sends              lst1=0:unbounded\n")):
        path = os.path.join(work_dir(), stem + ".c")
        with open(path, "w") as f:
            f.write((head % extra).replace("STEM", stem) + 'void %s_setup(void) { %s_class = class_new(gensym("%s"), '
                    '(t_newmethod)%s_new, 0, sizeof(t_%s), 0, 0); %s }\n' % (stem, stem, stem, stem, stem, add.replace("STEM", stem)))
        r = gen_text(stem, ["--class", stem, "--setup", stem + "_setup", "--src", path])
        check("sends: %s's %s sends one message per argument and is unbounded" % (
            stem, "`anything` method" if stem == "synany" else "list-typed inlet method"),
              r.returncode == 0 and want in r.stdout, r.stdout)


def read_provenance():
    """(path, upstream path, commit, sha256, licence) of each PROVENANCE line."""
    with open(os.path.join(g.EXT, "PROVENANCE")) as f:
        return [[c.strip() for c in ln.split(" | ")] for ln in f.read().splitlines() if ln.strip() and not ln.startswith("#")]


# A vendored source whose header names a licence other than its library's: path -> (the header's notice text, the SPDX id its
# PROVENANCE line starts with). A GPL header in any other file fails `test_provenance`, so a new one needs a row here and a line.
GPL_NOTICE = "GNU General Public License"
LICENCE_EXCEPTIONS = {
    "externals/src/cyclone/control/listfunnel.c": (GPL_NOTICE, "GPL-2.0-or-later"),  # from maxlib (Olaf Matthes)
}


def test_provenance():
    lines = read_provenance()
    bad = [p[0] for p in lines if len(p) != 5 or not os.path.exists(os.path.join(ROOT, p[0])) or g.sha256(os.path.join(ROOT, p[0])) != p[3]]
    check("PROVENANCE: every line has five fields and the sha256 of the file it names", not bad and lines, bad)
    listed = {p[0] for p in lines}
    vendored = set()
    for top in ("externals/src", "externals/include", "externals/licenses"):
        for d, _, fs in os.walk(os.path.join(ROOT, top)):
            vendored |= {os.path.relpath(os.path.join(d, f), ROOT) for f in fs}
    check("PROVENANCE: every vendored file has a line", vendored <= listed, sorted(vendored - listed))
    check("PROVENANCE: every line names a licence", all(len(p) == 5 and p[4] for p in lines), [p[0] for p in lines if len(p) < 5 or not p[4]])
    cyc_lines = [p for p in lines if p[0].startswith("externals/src/cyclone/")]
    check("PROVENANCE: the cyclone files are all at the one commit", cyc_lines and {p[2] for p in cyc_lines} == {g.CYC_COMMIT},
          [p[0] for p in cyc_lines if p[2] != g.CYC_COMMIT])
    bad = []
    for p in lines:
        if not p[0].startswith("externals/src/") or len(p) != 5:
            continue
        with open(os.path.join(ROOT, p[0]), errors="replace") as f:
            text = f.read()
        exc = LICENCE_EXCEPTIONS.get(p[0])
        if exc:
            ok = exc[0] in text and p[4].startswith(exc[1] + " ")
        else:
            ok = GPL_NOTICE not in text and (not p[0].startswith("externals/src/cyclone/") or "CYCLONE-LICENSE" in p[4])
        if not ok:
            bad.append(p[0])
    check("PROVENANCE: each source's licence is its library's unless its header names another, which LICENCE_EXCEPTIONS and its "
          "line record (%d exceptions)" % len(LICENCE_EXCEPTIONS), not bad, bad)
    listed_src = {p[0] for p in lines}
    check("PROVENANCE: every LICENCE_EXCEPTIONS file has a line", set(LICENCE_EXCEPTIONS) <= listed_src,
          sorted(set(LICENCE_EXCEPTIONS) - listed_src))
    bad = [n for n, m in g.MANIFEST.items() if "externals/" + m["src"] in LICENCE_EXCEPTIONS
           and m["licence"] != LICENCE_EXCEPTIONS["externals/" + m["src"]][1]]
    check("PROVENANCE: a MANIFEST class whose source is a licence exception carries that licence in its descriptor", not bad, bad)
    srcs = {os.path.join("externals", m["src"]) for m in g.MANIFEST.values()}
    check("PROVENANCE: every MANIFEST source is vendored and listed", srcs <= listed, sorted(srcs - listed))


def test_descriptors():
    have = sorted(f[:-5] for f in os.listdir(g.POOL_DIR) if f.endswith(".desc"))
    check("descriptors: the committed set is the MANIFEST (%d classes)" % len(g.MANIFEST), have == sorted(g.MANIFEST), have)
    ec = ext_census
    cyclone = sorted(n for n, m in g.MANIFEST.items() if m["lib"] == "cyclone")
    check("descriptors: the cyclone classes are the census's described classes", cyclone == sorted(ec.DESCRIBED), cyclone)
    refused = [n for n, _ in ec.NOT_DESCRIBED]
    check("descriptors: a class the census lists as not described has none", not set(refused) & set(have), set(refused) & set(have))
    prov = {p[0]: p for p in read_provenance()}
    bad = []
    for name, m in g.MANIFEST.items():
        p = prov.get("externals/" + m["src"])
        library = ec.read_desc(name)["library"] if os.path.exists(os.path.join(g.POOL_DIR, name + ".desc")) else ""
        if not p or p[1] != m["up"] or p[2] != m["commit"] or library.split()[:3] != [m["lib"], m["commit"], m["up"]] \
                or "sha256 " + p[3] not in library or g.sha256(src(m["src"])) != p[3]:
            bad.append(name)
    check("descriptors: each class's source is the PROVENANCE line's file (upstream path, commit, sha256), as its descriptor says", not bad, bad)
    fourth = [n for n in ec.FOURTH_BATCH]
    fifth = list(ec.FIFTH_BATCH)
    sixth_ = list(ec.SIXTH_BATCH)
    seventh = list(ec.SEVENTH_BATCH)
    eighth = list(ec.EIGHTH_BATCH)
    check("descriptors: the fourth batch's 13 classes, the fifth's 12, the sixth's 12, the seventh's 1 and the eighth's 2 are in the "
          "MANIFEST and described (68 = 28 + 13 + 12 + 12 + 1 + 2)",
          all(n in g.MANIFEST and n in have for n in fourth + fifth + sixth_ + seventh + eighth) and len(fourth) == 13
          and len(fifth) == 12 and len(sixth_) == 12 and seventh == ["scale"] and len(eighth) == 2 and len(have) == 68,
          (len(fourth), len(fifth), len(sixth_), seventh, eighth, len(have)))
    check("descriptors: the fifth to eighth batches' sources are vendored under control/ and the MANIFEST says so",
          all(g.MANIFEST[n]["src"] == "src/cyclone/control/%s.c" % n and g.MANIFEST[n]["up"] == "cyclone_objects/binaries/control/%s.c" % n
              for n in fifth + sixth_ + seventh + eighth), fifth + sixth_ + seventh + eighth)
    check("descriptors: each sixth- to eighth-batch descriptor's `library` line carries the sha256 of the vendored file, which "
          "PROVENANCE lists",
          all("sha256 %s " % g.sha256(src(g.MANIFEST[n]["src"])) in ec.read_desc(n)["library"] + " "
              and prov["externals/" + g.MANIFEST[n]["src"]][3] == g.sha256(src(g.MANIFEST[n]["src"]))
              for n in sixth_ + seventh + eighth),
          sixth_ + seventh + eighth)


def gen_text(name, rows_args):
    return g.sh([sys.executable, "-I", os.path.join(os.environ["PDLANG"], "harness", "ext_descgen.py")] + rows_args)


def test_generator():
    out = os.path.join(work_dir(), "desc_out")
    r = gen_text("all", ["--all", "--out", out])
    same = r.returncode == 0
    for name in g.MANIFEST:
        a = open(os.path.join(out, name + ".desc")).read() if os.path.exists(os.path.join(out, name + ".desc")) else None
        b = open(os.path.join(g.POOL_DIR, name + ".desc")).read()
        check("--all regenerates %s.desc byte for byte" % name, same and a == b)
    r = gen_text("check", ["--check"])
    want = {"avg~": ("s", "c"), "peakamp~": ("sc", "c"), "lrshift~": ("s", "s"), "bob~": ("sss", "s"), "choice": ("c", "c"),
            "phasewrap~": ("s", "s"), "atodb~": ("s", "s"), "dbtoa~": ("s", "s"), "delta~": ("s", "s"), "trunc~": ("s", "s"),
            "click~": ("s", "s"), "zerox~": ("s", "ss"), "slide~": ("scc", "s"), "rampsmooth~": ("scc", "s"),
            "change~": ("s", "s"), "mstosamps~": ("s", "sc"), "sampstoms~": ("s", "sc"), "count~": ("sc", "s"),
            "rdiv~": ("ss", "s"), "maximum~": ("ss", "s"), "minimum~": ("ss", "s"), "Pow~": ("ss", "s"), "downsamp~": ("ss", "s"),
            "rminus~": ("ss", "s"), "modulo~": ("ss", "s"), "degrade~": ("sss", "s"), "thresh~": ("sss", "s"), "Clip~": ("sss", "s")}
    want.update({c: (i, o) for c, _, _, i, o in FOURTH})
    want.update({c: ("c", "c") for c in ("atanh", "asinh", "acosh", "acos", "asin", "cosh", "sinh")})
    want.update({"rdiv": ("cc", "c"), "rminus": ("cc", "c"), "poltocar": ("cc", "cc"), "cartopol": ("cc", "cc"), "mean": ("c", "cc")})
    want.update({"linedrive": ("cc", "c"), "maximum": ("cc", "cc"), "minimum": ("cc", "cc"), "split": ("ccc", "cc"), "xbendout": ("cc", "c"),
                 "xbendout2": ("ccc", "c"), "xnoteout": ("cccc", "c"), "peak": ("cc", "ccc"), "trough": ("cc", "ccc"),
                 "accum": ("ccc", "c"), "flush": ("cc", "cc"), "midiflush": ("c", "c")})
    want.update({"scale": ("cccccc", "c")})
    want.update({"listfunnel": ("c", "c"), "midiformat": ("ccccccc", "c")})
    ok =r.returncode == 0 and set(want) == set(g.MANIFEST) and all(
        "check %s: inlets %s outlets %s ok" % (n, i, o) in r.stdout for n, (i, o) in want.items())
    check("--check: every descriptor (%d) equals the lets real libpd creates" % len(want), ok, r.stdout)
    r = gen_text("tamper", ["--check", "--desc-dir", os.path.join(TD, "tampered")])
    check("--check fails on a tampered descriptor and names the class and the let",
          r.returncode != 0 and "avg~: MISMATCH inlet 0" in r.stdout, r.stdout)


def test_refusals():
    byo = lambda cls, setup, f, *a: gen_text(cls, ["--class", cls, "--setup", setup, "--src", os.path.join(TD, f)] + list(a))
    r = byo("synvar", "synvar_setup", "synvar.c", "--args", "1", "--args", "2", "--args", "4")
    check("variadic class: outlets fitted as arg0 + 0", r.returncode == 0 and "variadic           outlets = arg0 + 0" in r.stdout, r.stdout)
    r = byo("synsq", "synsq_setup", "synsq.c", "--args", "1", "--args", "2", "--args", "3")
    check("variadic class with no fitting form: the measured table", r.returncode == 0 and "variadic           table [1]" in r.stdout, r.stdout)
    r = byo("synmalloc", "synmalloc_setup", "synmalloc.c")
    check("malloc class is refused with its symbol, not a link error", r.returncode == 1 and
          r.stdout.strip() == "externals: synmalloc: refused: calls malloc", r.stdout)
    # fmax and sincos are in glibc, wasi-libc and newlib's libm (the image's libm.a of thumbv7em hard float), as cross~ and phaseshift~ need
    path = os.path.join(work_dir(), "synmath.c")
    with open(path, "w") as f:
        f.write('#define _GNU_SOURCE\n#include <math.h>\n#include "m_pd.h"\nstatic t_class *synmath_class;\n'
                'typedef struct _synmath { t_object x_obj; double x_s, x_c; } t_synmath;\n'
                'static void *synmath_new(void) { t_synmath *x = (t_synmath *)pd_new(synmath_class); double s, c;\n'
                '  sincos(fmax(0.5, 0.25), &s, &c); x->x_s = s; x->x_c = c; return x; }\n'
                'void synmath_setup(void) { synmath_class = class_new(gensym("synmath"), (t_newmethod)synmath_new, 0, sizeof(t_synmath), 0, 0); }\n')
    r = gen_text("synmath", ["--class", "synmath", "--setup", "synmath_setup", "--src", path])
    check("a class that calls fmax and sincos is described, not refused", r.returncode == 0 and "class              synmath" in r.stdout, r.stdout)


def test_byo_loop():
    """Pd's own loop~ wraps its class in `#ifdef PD`: the generator compiles with -DPD as Pd's build does, so the
    bring-your-own path describes it, as the descriptor the --ext-path rows read (harness/testdata/extpath-cycle287)."""
    src = os.path.join(g.EXT, "src", "pd", "loop~.c")
    want = open(os.path.join(HERE, "testdata", "extpath-cycle287", "descriptors", "loop~.desc")).read()
    r = gen_text("loop~", ["--class", "loop~", "--setup", "loop_tilde_setup", "--src", src])
    check("--class loop~ (Pd's extra/loop~, its body under #ifdef PD) gives the committed test descriptor byte for byte",
          r.returncode == 0 and r.stdout == want, r.stdout[-400:])


MANIFEST_HEAD = "# a test library of two core classes\nlibrary  cyclone\ncommit   9bc7fd1\ninclude  %s\nlib      pdlang_test\n\n"


def test_manifest():
    """`--manifest` (an externals library kept outside the tree, as pdlang-cyclone's manifest.txt): a manifest of two core
    classes, one with a heap cap and several vectors, gives their committed descriptors byte for byte and passes --check;
    a malformed manifest is refused naming its line."""
    d = os.path.join(work_dir(), "manifest")
    os.makedirs(d, exist_ok=True)
    cyc = os.path.join(g.EXT, "src", "cyclone")
    text = (MANIFEST_HEAD % os.path.join(cyc, "shared")
            + "avg~ | avg_tilde_setup | %s/avg.c | cyclone_objects/binaries/audio/avg.c | BSD-3 | mixed | 0 | -\n" % cyc
            + "scale | scale_setup | %s/control/scale.c | cyclone_objects/binaries/control/scale.c | BSD-3 | control | 16 | "
              "- ; 0 10 0 100 ; 0 1 0 1 2 ; 5 5 0 1 ; 0 1 1 0 0.5\n" % cyc)
    path = os.path.join(d, "manifest.txt")
    with open(path, "w") as f:
        f.write(text)
    head, rows = g.read_manifest(path)
    check("read_manifest: the header and the rows in the file's order", list(rows) == ["avg~", "scale"]
          and head["include"] == [os.path.join(cyc, "shared")] and head["lib"] == "pdlang_test"
          and rows["scale"]["vectors"] == ["", "0 10 0 100", "0 1 0 1 2", "5 5 0 1", "0 1 1 0 0.5"] and rows["scale"]["heap_msg"] == 16,
          (head, rows))
    out = os.path.join(d, "out")
    r = gen_text("manifest", ["--manifest", path, "--out", out])
    for name in ("avg~", "scale"):
        a = open(os.path.join(out, name + ".desc")).read() if os.path.exists(os.path.join(out, name + ".desc")) else None
        check("--manifest writes %s.desc byte for byte as the committed one" % name,
              r.returncode == 0 and a == open(os.path.join(g.POOL_DIR, name + ".desc")).read(), r.stdout[-400:])
    r = gen_text("manifest-check", ["--check", "--manifest", path, "--desc-dir", out])
    check("--check --manifest creates the manifest's classes in libpd with their lets", r.returncode == 0
          and "check avg~: inlets s outlets c ok" in r.stdout and "check scale: inlets cccccc outlets c ok" in r.stdout, r.stdout)
    r = gen_text("manifest-out", ["--manifest", path])
    check("--manifest without --out is refused (the committed descriptors are --all's)", r.returncode == 2
          and "--manifest needs --out" in r.stdout, r.stdout)
    for what, row, want in (("a row of seven columns", "avg~ | avg_tilde_setup | a.c | u | BSD-3 | mixed | 0", "has 7 columns"),
                            ("an unknown kind", "avg~ | avg_tilde_setup | a.c | u | BSD-3 | unit | 0 | -", "kind `unit`"),
                            ("a row without vectors", "avg~ | avg_tilde_setup | a.c | u | BSD-3 | mixed | 0 | ", "the vectors")):
        bad = os.path.join(d, "bad.txt")
        with open(bad, "w") as f:
            f.write(MANIFEST_HEAD % "inc" + row + "\n")
        r = gen_text("manifest-bad", ["--manifest", bad, "--out", out])
        check("--manifest refuses %s, naming its line" % what, r.returncode == 1 and "bad.txt:7:" in r.stdout and want in r.stdout,
              r.stdout)


def main():
    # pdlang's harness/test_ext_descgen.py runs the shim's and the generator's own cases (the extra/ classes, the synthetic
    # inlet and scalar classes, provenance, regeneration, refusals, the manifest path); the functions of those cases left in
    # this file are not run here
    for t in (test_avg, test_peakamp, test_atodb, test_dbtoa, test_delta, test_phasewrap,
              test_trunc, test_click, test_zerox, test_slide, test_rampsmooth, test_change, test_mstosamps, test_sampstoms,
              test_count, test_binary_third_batch, test_clip, test_thresh, test_downsamp, test_degrade,
              test_fourth_batch_runs, test_deltaclip, test_round, test_pong, test_control_unary, test_control_rdiv_rminus,
              test_control_pairs, test_control_mean, test_control_descriptors, test_control_sixth, test_control_sixth_descriptors,
              test_control_scale, test_control_eighth, test_control_sends):
        try:
            t()
        except AssertionError as e:
            check(t.__name__, False, e)
    print("%d failed" % fails if fails else "all passed")
    return 1 if fails else 0


if __name__ == "__main__":
    if not os.environ.get("SCRATCH_DIR"):
        sys.exit("test_ext_descgen: set SCRATCH_DIR")
    sys.exit(main())
