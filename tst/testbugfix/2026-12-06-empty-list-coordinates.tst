#@local v,b
gap> START_TEST("empty-list-coordinates");
gap> v:=VectorSpace(GF(2),[],[]);; b:=Basis(v);;
gap> [Coefficients(b,Zero(v)),LinearCombination(b,[]) = Zero(v)];
[ [  ], true ]
gap> Coefficients(Basis(TrivialSubspace(GF(2)^2)),[]);
fail
gap> STOP_TEST("empty-list-coordinates");
