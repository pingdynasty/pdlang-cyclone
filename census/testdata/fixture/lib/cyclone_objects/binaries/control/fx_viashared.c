/* Refused, named state, through a shared C file: the closure follows fx_shared_bind into shared/fx_shared.c. */
#include "m_pd.h"
#include "fx_shared.h"

static void *fx_viashared_new(void) { t_object *x = pd_new(0); fx_shared_bind(x); return x; }

void fx_viashared_setup(void)
{
    class_new(gensym("fx_viashared"), (t_newmethod)fx_viashared_new, 0, sizeof(t_object), 0, 0);
}
