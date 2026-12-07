#@local a
gap> START_TEST("singular-block-matrix-inverse.tst");
gap> Inverse(AsBlockMatrix([[1,2],[2,4]],2,2));
fail
gap> a:=AsBlockMatrix([[1,2],[0,1]],2,2);;
gap> MatrixByBlockMatrix(Inverse(a));
[ [ 1, -2 ], [ 0, 1 ] ]
gap> STOP_TEST("singular-block-matrix-inverse.tst");
