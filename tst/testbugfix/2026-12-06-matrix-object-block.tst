#@local f,block,m
gap> START_TEST("matrix-object-block");
gap> f := GF(3);; block := NewMatrix(IsPlistMatrixRep, f, 2, [[1,2]*One(f)]);;
gap> m := MatrixByBlockMatrix(BlockMatrix([[1,2,block]],1,2));;
gap> m = [[0,0,1,2]*One(f)];
true
gap> STOP_TEST("matrix-object-block");
