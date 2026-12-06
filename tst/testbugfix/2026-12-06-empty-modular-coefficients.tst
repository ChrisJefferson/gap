#@local a
gap> START_TEST("empty-modular-coefficients");
gap> a:=[5];; [ReduceCoeffsMod(a,0,3),ReduceCoeffsMod(a,0,[1],1,3),a];
[ 0, 0, [ 5 ] ]
gap> STOP_TEST("empty-modular-coefficients");
