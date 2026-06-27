### INSIEMI ###
set R;
set C;
set V;

set R1;
set R2;
set R3;

set C1;
set C2;
set C3;

### PARAMETRI ###
param valore{R, C} integer, >= 0, <= 9;

### VARIABILI ###
var x {R, C, V} binary;

### VINCOLI ###
subject to ControlloRighe{r in R, v in V}:
    sum {c in C} x[r,c,v] = 1;
	
subject to ControlloColonne{c in C, v in V}:
    sum {r in R} x[r,c,v] = 1;
	
subject to CellaPiena{r in R, c in C}:
    sum {v in V} x[r,c,v] = 1; 
	
subject to Block1 {v in V}:
    sum {r in R1, c in C1} x[r,c,v] = 1;

subject to Block2 {v in V}:
    sum {r in R1, c in C2} x[r,c,v] = 1;

subject to Block3 {v in V}:
    sum {r in R1, c in C3} x[r,c,v] = 1;

subject to Block4 {v in V}:
    sum {r in R2, c in C1} x[r,c,v] = 1;

subject to Block5 {v in V}:
    sum {r in R2, c in C2} x[r,c,v] = 1;

subject to Block6 {v in V}:
    sum {r in R2, c in C3} x[r,c,v] = 1;

subject to Block7 {v in V}:
    sum {r in R3, c in C1} x[r,c,v] = 1;

subject to Block8 {v in V}:
    sum {r in R3, c in C2} x[r,c,v] = 1;

subject to Block9 {v in V}:
    sum {r in R3, c in C3} x[r,c,v] = 1;

subject to CelleOccupate {r in R, c in C: valore[r,c] > 0}:
    x[r,c, valore[r,c]] = 1;
	
### FUNZIONE OBIETTIVO ###

minimize Dummy:
    0;