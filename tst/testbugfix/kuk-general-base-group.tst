#@local g,b,x
gap> START_TEST("kuk-general-base-group.tst");
gap> g := CyclicGroup(23);; b := GroupHomomorphismByFunction(g,Group(()),x->());;
gap> x := KuKGenerators(g,b,IdentityMapping(g))[1];;
gap> [IsOne(x),IsOne(x^23)];
[ false, true ]
gap> g := FreeGroup(1);; b := GroupHomomorphismByFunction(g,Group(()),x->());;
gap> IsOne(KuKGenerators(g,b,IdentityMapping(g))[1]^23);
false
gap> STOP_TEST("kuk-general-base-group.tst");
