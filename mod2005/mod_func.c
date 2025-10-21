#include <stdio.h>
#include "hocdec.h"
#define IMPORT extern __declspec(dllimport)
IMPORT int nrnmpi_myid, nrn_nobanner_;

extern void _kaf_reg();
extern void _kir_reg();
extern void _krp_reg();
extern void _naf_reg();

void modl_reg(){
	//nrn_mswindll_stdio(stdin, stdout, stderr);
    if (!nrn_nobanner_) if (nrnmpi_myid < 1) {
	fprintf(stderr, "Additional mechanisms from files\n");

fprintf(stderr," kaf.mod");
fprintf(stderr," kir.mod");
fprintf(stderr," krp.mod");
fprintf(stderr," naf.mod");
fprintf(stderr, "\n");
    }
_kaf_reg();
_kir_reg();
_krp_reg();
_naf_reg();
}
