/* Refused, named state: binds itself to a symbol. */
#include "m_pd.h"

static void *fx_named_new(void) { t_object *x = pd_new(0); pd_bind(x, gensym("fx_name")); return x; }

void fx_named_setup(void)
{
    class_new(gensym("fx_named"), (t_newmethod)fx_named_new, 0, sizeof(t_object), 0, 0);
}
