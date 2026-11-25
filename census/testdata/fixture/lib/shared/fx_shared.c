/* A library-shared helper: its own Pd API calls count for each class that links it. */
#include "fx_shared.h"

void fx_shared_bind(t_object *x) { pd_bind(x, gensym("fx_shared")); }
