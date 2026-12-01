// Values of Atmos as C numbers and strings, for the C of the engine
// (`eng/eng.h`) and of the physics (`eng/phys.h`), which are modules of
// their own (`import`), each one a C unit: each includes this file.
// The functions keep no state, so a copy in each unit is harmless.

#ifndef EG_VAL_H
#define EG_VAL_H

static inline int eg_int (AVal v) {
    return a_isnum(v) ? (int) a_dbl(v) : 0;
}

static inline double eg_dbl (AVal v) {
    return a_isnum(v) ? a_dbl(v) : 0.0;
}

static inline const char* eg_cstr (AVal v) {
    return (v.type == A_STR) ? A_STR_OF(v)->s : NULL;
}

#endif
