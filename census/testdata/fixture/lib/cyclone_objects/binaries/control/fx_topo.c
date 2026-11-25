/* Refused, patch topology: walks the patch's connections. */
#include "m_pd.h"

static void fx_topo_bang(t_object *x)
{
    t_object *dest;
    t_inlet *in;
    int which;
    obj_nexttraverseoutlet(0, &dest, &in, &which);
}
static void *fx_topo_new(void) { return pd_new(0); }

void fx_topo_setup(void)
{
    t_class *c = class_new(gensym("fx_topo"), (t_newmethod)fx_topo_new, 0, sizeof(t_object), 0, 0);
    class_addbang(c, (t_method)fx_topo_bang);
}
