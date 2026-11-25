/* Refused, proxy inlets: a pointer method. */
#include "m_pd.h"

static void fx_proxy_pointer(t_object *x) { }
static void *fx_proxy_new(void) { return pd_new(0); }

void fx_proxy_setup(void)
{
    t_class *c = class_new(gensym("fx_proxy"), (t_newmethod)fx_proxy_new, 0, sizeof(t_object), 0, 0);
    class_addpointer(c, (t_method)fx_proxy_pointer);
}
