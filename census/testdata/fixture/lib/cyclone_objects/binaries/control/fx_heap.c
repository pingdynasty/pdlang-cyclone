/* Refused, heap: libc allocation instead of getbytes. */
#include <stdlib.h>
#include "m_pd.h"

static void fx_heap_bang(t_object *x) { free(malloc(16)); }
static void *fx_heap_new(void) { return pd_new(0); }

void fx_heap_setup(void)
{
    t_class *c = class_new(gensym("fx_heap"), (t_newmethod)fx_heap_new, 0, sizeof(t_object), 0, 0);
    class_addbang(c, (t_method)fx_heap_bang);
}
