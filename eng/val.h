// Values of Atmos as C numbers and strings, for the C of the engine
// (`eng/eng.h`) and of the physics (`eng/phys.h`), which are modules of
// their own (`import`), each one a C unit: each includes this file.
// The functions keep no state, so a copy in each unit is harmless.
//
// Class of C (PORTS.md, 6): glue of the bindings above. A number that
// is not one reads as 0 (optional arguments of the engine pass `nil`).

#ifndef EG_VAL_H
#define EG_VAL_H

static inline int eg_int (AVal v) {
    return a_isnum(v) ? (int) a_dbl(v) : 0;
}

static inline double eg_dbl (AVal v) {
    return a_isnum(v) ? a_dbl(v) : 0.0;
}

#endif
