#@local a,b
gap> START_TEST("zero-row-matrix-comparison.tst");
gap> a:=NewZeroMatrix(IsPlistMatrixRep,GF(3),0,2);; b:=ZeroMatrix(0,3,a);;
gap> [a=b,Length(Set([b,a,b])),a=ZeroMatrix(0,2,b)];
[ false, 2, true ]
gap> STOP_TEST("zero-row-matrix-comparison.tst");
