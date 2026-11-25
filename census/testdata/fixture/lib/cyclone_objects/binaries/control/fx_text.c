/* Refused, text / binbuf: builds a binbuf. */
#include "m_pd.h"

static void fx_text_bang(t_object *x) { binbuf_free(binbuf_new()); }
static void *fx_text_new(void) { return pd_new(0); }

void fx_text_setup(void)
{
    t_class *c = class_new(gensym("fx_text"), (t_newmethod)fx_text_new, 0, sizeof(t_object), 0, 0);
    class_addbang(c, (t_method)fx_text_bang);
}
