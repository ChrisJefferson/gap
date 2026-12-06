#@local b,v
gap> START_TEST("empty-relative-basis.tst");
gap> v := TrivialSubspace(Rationals^2);; b := Basis(v);;
gap> List([RelativeBasis(b,[]),RelativeBasisNC(b,[])],r->Coefficients(r,Zero(v)));
[ [  ], [  ] ]
gap> RelativeBasis(Basis(Rationals^2),[]) = fail;
true
gap> STOP_TEST("empty-relative-basis.tst");
