/* Refused, gui: the first cause is the first matching category (gui before heap), and its first symbol in name order
   (`sys_gui` before `sys_vgui`); `malloc` is a later category's symbol. */
#include <stdlib.h>
#include "m_pd.h"

static void fx_first_bang(t_object *x)
{
    char *s = malloc(8);
    sys_vgui("pdtk_fixture\n");
    sys_gui("pdtk_fixture\n");
    free(s);
}
static void *fx_first_new(void) { return pd_new(0); }

void fx_first_setup(void)
{
    t_class *c = class_new(gensym("fx_first"), (t_newmethod)fx_first_new, 0, sizeof(t_object), 0, 0);
    class_addbang(c, (t_method)fx_first_bang);
}
