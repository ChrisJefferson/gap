#@local b,e
gap> START_TEST("identity-rectangular-matrix-blocks.tst");
gap> b:=AsBlockMatrix([[1,2],[3,4]],1,2);;
gap> e:=One(b);;
gap> [MatrixByBlockMatrix(e)=IdentityMat(2),e*b=b,b*e=b];
[ true, true, true ]
gap> STOP_TEST("identity-rectangular-matrix-blocks.tst");
