gap> START_TEST("simplex-ratio");
gap> SimplexMethod([[1],[1]],[0,2],[1]);
[ [ 0 ], 0 ]
gap> SimplexMethod([[0,-1],[-1,0]],[1,1],[1,0]);
"Feasible region unbounded!"
gap> STOP_TEST("simplex-ratio");
