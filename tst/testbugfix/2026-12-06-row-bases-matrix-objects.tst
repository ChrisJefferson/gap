#@local f,m,b
gap> START_TEST("row-bases-matrix-objects");
gap> f:=GF(3);; m:=NewMatrix(IsGenericMatrixRep,f,2,[[1,2],[2,1]]*One(f));;
gap> b:=BaseMat(m);; [Length(b),List(b[1])=[1,2]*One(f),BaseMatDestructive(MutableCopyMatrix(m))=b];
[ 1, true, true ]
gap> STOP_TEST("row-bases-matrix-objects");
