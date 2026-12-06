#@local f,g
gap> START_TEST("growth-function-uncached-finiteness.tst");
gap> f:=FreeGroup("a");; g:=f/[f.1^4];;
gap> GrowthFunctionOfGroup(g);
[ 1, 2, 1 ]
gap> STOP_TEST("growth-function-uncached-finiteness.tst");
