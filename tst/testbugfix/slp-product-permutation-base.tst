#@local a,b,c
gap> START_TEST("slp-product-permutation-base.tst");
gap> a:=StraightLineProgGens([(1,2)],[1])[1];;
gap> b:=StraightLineProgGens([(1,3)],[1])[1];;
gap> c:=a*b*a;;
gap> [EvalStraightLineProgElm(c), IsOne(c), IsOne(c*c)];
[ (2,3), false, true ]
gap> STOP_TEST("slp-product-permutation-base.tst");
