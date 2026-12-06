#@local v,V,b
gap> START_TEST("non-gaussian-vector-objects.tst");
gap> v := NewVector(IsPlistVectorRep,CF(3),[1,E(3)]);;
gap> V := VectorSpace(Rationals,[v]);; b := Basis(V,[v]);;
gap> Coefficients(b,2*v);
[ 2 ]
gap> UglyVector(V,NiceVector(V,v)) + Zero(V) = v;
true
gap> STOP_TEST("non-gaussian-vector-objects.tst");
