/* Admitted, mixed: dsp_add and a control outlet call. */
#include "m_pd.h"

static t_outlet *fx_mixed_out;
static t_int *fx_mixed_perform(t_int *w) { outlet_float(fx_mixed_out, 0); return w + 1; }
static void fx_mixed_dsp(t_object *x, t_symbol *sp) { dsp_add(fx_mixed_perform, 1, x); }
static void *fx_mixed_new(void) { t_object *x = pd_new(0); fx_mixed_out = outlet_new(x, &s_float); return x; }

void fx_mixed_setup(void)
{
    t_class *c = class_new(gensym("fx_mixed~"), (t_newmethod)fx_mixed_new, 0, sizeof(t_object), 0, 0);
    class_addmethod(c, (t_method)fx_mixed_dsp, gensym("dsp"), 0);
}
