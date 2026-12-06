#@local a
gap> START_TEST("modular-polynomial-remainders");
gap> a:=[6,-1];; [ReduceCoeffsMod(a,[1,0,1],3),a];
[ 2, [ 0, 2 ] ]
gap> a:=[0,0,1];; [ReduceCoeffsMod(a,[0,1,3],3),a];
[ 0, [ 0, 0, 0 ] ]
gap> STOP_TEST("modular-polynomial-remainders");
