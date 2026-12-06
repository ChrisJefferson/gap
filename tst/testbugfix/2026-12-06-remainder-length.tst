#@local a
gap> START_TEST("remainder-length");
gap> a:=[0,0,1];; [ReduceCoeffs(a,[0,1]),a];
[ 0, [ 0, 0, 0 ] ]
gap> a:=[2,0,0,1];; [ReduceCoeffs(a,[0,0,1]),a];
[ 1, [ 2, 0, 0, 0 ] ]
gap> STOP_TEST("remainder-length");
