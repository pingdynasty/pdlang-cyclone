/* Does not compile: the census records `nocompile`. */
#include "m_pd.h"

static void fx_nocompile_bang(t_object *x) { this is not C }

void fx_nocompile_setup(void)
{
    class_new(gensym("fx_nocompile"), 0, 0, sizeof(t_object), 0, 0);
}
