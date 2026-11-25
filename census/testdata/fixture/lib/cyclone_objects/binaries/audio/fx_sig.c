/* Admitted, signal: dsp_add and no control outlet call.
 * The creators below name classes only in comments, so they must not map: fx_ghost~ is in the inventory (unmapped). */
#include "m_pd.h"

/* class_addcreator((t_newmethod)fx_sig_new, gensym("fx_ghost~"), 0); */
// class_new(gensym("fx_ghost~"), (t_newmethod)fx_sig_new, 0, sizeof(t_object), 0, 0);
/* a block comment
   class_addcreator((t_newmethod)fx_sig_new, gensym("fx_ghost~"), 0);
   over two lines */
/* A string literal keeps what looks like a comment opener or a line comment, so the real class below still maps. */
static const char *fx_note[] = { "/* not a comment", "// nor this", "it's" };

static t_int *fx_sig_perform(t_int *w) { return w + 1; }
static void fx_sig_dsp(t_object *x, t_symbol *sp) { dsp_add(fx_sig_perform, 1, x); }
static void *fx_sig_new(void) { t_object *x = pd_new(0); outlet_new(x, &s_signal); return x; }

void fx_sig_setup(void)
{
    t_class *c = class_new(gensym("fx_sig~"), (t_newmethod)fx_sig_new, 0, sizeof(t_object), 0, 0);
    class_addmethod(c, (t_method)fx_sig_dsp, gensym("dsp"), 0);
    class_addmethod(c, nullfn, &s_signal, 0);
}
