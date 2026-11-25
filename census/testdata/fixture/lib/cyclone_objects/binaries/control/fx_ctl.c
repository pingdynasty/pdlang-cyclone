/* Admitted, control: a bang method and a float outlet, no dsp_add. */
#include "m_pd.h"

static t_outlet *fx_ctl_out;
static void fx_ctl_bang(t_object *x) { outlet_float(fx_ctl_out, 1); }
static void *fx_ctl_new(void) { t_object *x = pd_new(0); fx_ctl_out = outlet_new(x, &s_float); return x; }

void fx_ctl_setup(void)
{
    t_class *c = class_new(gensym("fx_ctl"), (t_newmethod)fx_ctl_new, 0, sizeof(t_object), 0, 0);
    class_addbang(c, (t_method)fx_ctl_bang);
}
