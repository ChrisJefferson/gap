#@local g,l,f
gap> START_TEST("group-lie-map-degree");
gap> g := Group((1,2,3,4));; l := JenningsLieAlgebra(g);;
gap> f := NaturalHomomorphismOfLieAlgebraFromNilpotentGroup(l);;
gap> [f(g.1,1)=Basis(l)[1],f(g.1^2,2)=Basis(l)[2]];
[ true, true ]
gap> STOP_TEST("group-lie-map-degree");
