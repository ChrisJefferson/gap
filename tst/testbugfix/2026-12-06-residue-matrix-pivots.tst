#@local a,r
gap> START_TEST("residue-matrix-pivots");
gap> r:=Integers mod 9;; a:=[[3,1,0],[1,0,0],[0,0,1]]*One(r);;
gap> List([a,NewMatrix(IsPlistMatrixRep,r,3,a)],m->Int(Determinant(m)));
[ 8, 8 ]
gap> STOP_TEST("residue-matrix-pivots");
