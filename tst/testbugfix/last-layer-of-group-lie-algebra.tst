#@local g,l,f
gap> START_TEST("last-layer-of-group-lie-algebra");
gap> g := CyclicGroup(2);; l := JenningsLieAlgebra(g);;
gap> f := NaturalHomomorphismOfLieAlgebraFromNilpotentGroup(l);;
gap> [f(g.1,1)=Basis(l)[1],IsZero(f(One(g),2))];
[ true, true ]
gap> STOP_TEST("last-layer-of-group-lie-algebra");
