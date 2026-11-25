/* Refused, files: opens a file. */
#include <stdio.h>
#include "m_pd.h"

static void fx_files_bang(t_object *x) { FILE *f = fopen("fixture.txt", "r"); (void)f; }
static void *fx_files_new(void) { return pd_new(0); }

void fx_files_setup(void)
{
    t_class *c = class_new(gensym("fx_files"), (t_newmethod)fx_files_new, 0, sizeof(t_object), 0, 0);
    class_addbang(c, (t_method)fx_files_bang);
}
