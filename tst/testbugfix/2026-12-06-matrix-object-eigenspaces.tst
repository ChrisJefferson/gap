#@local f,m,v
gap> START_TEST("matrix-object-eigenspaces");
gap> f := GF(3);; m := NewMatrix(IsPlistMatrixRep,f,2,[[1,1],[0,1]]*One(f));;
gap> List(Eigenspaces(f,m),Dimension);
[ 1 ]
gap> v := Eigenvectors(f,m);; Length(v)=1 and v[1]*m=v[1];
true
gap> STOP_TEST("matrix-object-eigenspaces");
