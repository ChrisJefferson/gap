#@local f,g
gap> START_TEST("inverse-coset-column");
gap> f:=FreeGroup(1);; g:=f/[f.1^2];;
gap> CheckCosetTableFpGroup(g,[[2,1],[2,1,3]]);
Error, table has columns of different length
gap> CheckCosetTableFpGroup(g,[[2,1],[2,1]]);
gap> STOP_TEST("inverse-coset-column");
