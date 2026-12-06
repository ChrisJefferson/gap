#@local f,g,rels,p
gap> START_TEST("cyclic-join-renumbered-exponents.tst");
gap> f := FreeGroup(4);; g := GeneratorsOfGroup(f);;
gap> rels := [g[1]^2,g[2]^3,g[3]^4,g[4]^5];;
gap> Append(rels,List(Combinations(g,2),pair -> Comm(pair[1],pair[2])));;
gap> p := PresentationFpGroup(f/rels,0);; TzSubstituteCyclicJoins(p);;
gap> Size(FpGroupPresentation(p));
120
gap> STOP_TEST("cyclic-join-renumbered-exponents.tst");
