#@local f,a,g,h
gap> START_TEST("projective-matrix-objects");
gap> f:=GF(4);; a:=NewMatrix(IsPlistMatrixRep,f,2,[[1,1],[0,1]]*One(f));;
gap> g:=Group([a,Z(4)*One(a)]);; h:=ProjectiveActionHomomorphismMatrixGroup(g);;
gap> [Order(Image(h,a)),IsOne(Image(h,Z(4)*One(a))),Size(Image(h))];
[ 2, true, 2 ]
gap> STOP_TEST("projective-matrix-objects");
