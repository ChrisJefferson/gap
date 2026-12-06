#@local f,m,expected
gap> START_TEST("rref-matrix-objects");
gap> f:=GF(5);; m:=NewMatrix(IsGenericMatrixRep,f,3,[[0,1,2],[2,1,0]]*One(f));;
gap> expected:=[[1,0,4],[0,1,2]]*One(f);;
gap> Unpack(RREF(m))=expected;
true
gap> TriangulizeMat(m);; Unpack(m)=expected;
true
gap> STOP_TEST("rref-matrix-objects");
