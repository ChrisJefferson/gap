#@local g,t
gap> START_TEST("complement-classes-ea-endpoints.tst");
gap> g := ElementaryAbelianGroup(4);; t := TrivialSubgroup(g);;
gap> [ComplementClassesRepresentativesEA(g,g)=[t],ComplementClassesRepresentativesEA(g,t)=[g]];
[ true, true ]
gap> STOP_TEST("complement-classes-ea-endpoints.tst");
