/* Refused, stdio / os: writes to stderr. */
#include <stdio.h>
#include "m_pd.h"

static void fx_stdio_bang(t_object *x) { fprintf(stderr, "fixture\n"); }
static void *fx_stdio_new(void) { return pd_new(0); }

void fx_stdio_setup(void)
{
    t_class *c = class_new(gensym("fx_stdio"), (t_newmethod)fx_stdio_new, 0, sizeof(t_object), 0, 0);
    class_addbang(c, (t_method)fx_stdio_bang);
}
