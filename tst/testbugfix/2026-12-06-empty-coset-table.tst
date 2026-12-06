#@local g,t
gap> START_TEST("empty-coset-table");
gap> g:=FreeGroup(0)/[];; t:=CosetTableBySubgroup(g,g);;
gap> CheckCosetTableFpGroup(g,t);
gap> [IndexCosetTab(t),SpanningTree(t),SpanningTree([[1],[1]])];
[ 1, [ [ 0 ], [ 0 ] ], [ [ 0 ], [ 0 ] ] ]
gap> STOP_TEST("empty-coset-table");
