File del progetto
sudoku.mod: contiene la formulazione matematica del problema, con insiemi, parametri, variabili decisionali, funzione obiettivo e vincoli.
sudoku.dat: contiene i dati del Sudoku da risolvere, ovvero i valori inizialmente assegnati alla griglia.
sudoku.run: esegue il modello, carica i dati, richiama il solver Gurobi e visualizza la soluzione ottenuta.
Esecuzione

Per eseguire il progetto è sufficiente avviare lo script contenente i seguenti comandi:

reset;
model sudoku.mod;
data sudoku.dat;
option solver gurobi;
solve;
display {r in R, c in C} sum {v in V} v*x[r,c,v];
display solve_result;
display solve_message;

Al termine dell'esecuzione verrà mostrata la griglia del Sudoku risolta e l'esito della procedura di ottimizzazione