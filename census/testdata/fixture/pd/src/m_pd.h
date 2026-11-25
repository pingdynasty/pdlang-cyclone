/* A stand-in for Pd's m_pd.h: only the declarations the census fixture's sources use, so the self-test needs no Pd tree.
   The census reads the `EXTERN` lines as the list of Pd API names. */
#ifndef FIXTURE_M_PD_H
#define FIXTURE_M_PD_H

#define EXTERN extern
typedef float t_float;
typedef int t_int;
typedef struct _symbol { const char *s_name; } t_symbol;
typedef struct _class t_class;
typedef struct _object { t_class *te_g; } t_object;
typedef struct _outlet t_outlet;
typedef struct _inlet t_inlet;
typedef struct _binbuf t_binbuf;
typedef struct _glist t_glist;
typedef void *(*t_newmethod)(void);
typedef void (*t_method)(void);
typedef t_int *(*t_perfroutine)(t_int *args);

EXTERN t_symbol s_float, s_signal;

EXTERN t_symbol *gensym(const char *s);
EXTERN t_class *class_new(t_symbol *name, t_newmethod newmethod, t_method freemethod, int size, int flags, int arg1, ...);
EXTERN void class_addmethod(t_class *c, t_method fn, t_symbol *sel, int arg1, ...);
EXTERN void class_addbang(t_class *c, t_method fn);
EXTERN void class_addpointer(t_class *c, t_method fn);
EXTERN t_object *pd_new(t_class *c);
EXTERN t_outlet *outlet_new(t_object *owner, t_symbol *s);
EXTERN void outlet_float(t_outlet *x, t_float f);
EXTERN void dsp_add(t_perfroutine f, int n, ...);
EXTERN void nullfn(void);
EXTERN void post(const char *fmt, ...);
EXTERN void sys_vgui(char *fmt, ...);
EXTERN void sys_gui(char *s);
EXTERN void *obj_nexttraverseoutlet(void *oc, t_object **dest, t_inlet **in, int *whichin);
EXTERN void canvas_open(void *x, const char *name, const char *ext, char *dirresult, char **nameresult, unsigned int size, int bin);
EXTERN void pd_bind(t_object *x, t_symbol *s);
EXTERN t_binbuf *binbuf_new(void);
EXTERN void binbuf_free(t_binbuf *x);
EXTERN int sys_getversion(void);

#endif
