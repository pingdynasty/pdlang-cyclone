/* Refused, gui: a Tcl command through sys_vgui. */
#include "m_pd.h"

static void fx_gui_bang(t_object *x) { sys_vgui("pdtk_fixture %lx\n", (unsigned long)x); }
static void *fx_gui_new(void) { return pd_new(0); }

void fx_gui_setup(void)
{
    t_class *c = class_new(gensym("fx_gui"), (t_newmethod)fx_gui_new, 0, sizeof(t_object), 0, 0);
    class_addbang(c, (t_method)fx_gui_bang);
}
