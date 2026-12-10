/* Refused, unlisted Pd API: a Pd function in no refusal category and outside the externals runtime set. */
#include "m_pd.h"

static void fx_unlisted_bang(t_object *x) { post("%d", sys_getversion()); }
static void *fx_unlisted_new(void) { return pd_new(0); }

void fx_unlisted_setup(void)
{
    t_class *c = class_new(gensym("fx_unlisted"), (t_newmethod)fx_unlisted_new, 0, sizeof(t_object), 0, 0);
    class_addbang(c, (t_method)fx_unlisted_bang);
}
