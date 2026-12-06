#@local f,g
gap> START_TEST("growth-function-permutation-image.tst");
gap> f:=FreeGroup("a");; g:=f/[f.1^3];;
gap> IsFinite(g);
true
gap> GrowthFunctionOfGroup(g);
[ 1, 2 ]
gap> GrowthFunctionOfGroup(g,1);
[ 1, 2 ]
gap> Length(Factorization(g,g.1^-1));
1
gap> STOP_TEST("growth-function-permutation-image.tst");
