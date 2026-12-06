#@local f
gap> START_TEST("zero-column-plist-rank");
gap> f:=GF(3);; List([0..2],n->RankMat(NewZeroMatrix(IsPlistMatrixRep,f,n,0)));
[ 0, 0, 0 ]
gap> STOP_TEST("zero-column-plist-rank");
