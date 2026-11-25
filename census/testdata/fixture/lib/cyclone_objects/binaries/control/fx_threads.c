/* Refused, threads: yields the processor. */
#include <sched.h>
#include "m_pd.h"

static void fx_threads_bang(t_object *x) { sched_yield(); }
static void *fx_threads_new(void) { return pd_new(0); }

void fx_threads_setup(void)
{
    t_class *c = class_new(gensym("fx_threads"), (t_newmethod)fx_threads_new, 0, sizeof(t_object), 0, 0);
    class_addbang(c, (t_method)fx_threads_bang);
}
