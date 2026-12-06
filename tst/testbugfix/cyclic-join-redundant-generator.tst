#@local f,a,b,z,p
gap> START_TEST("cyclic-join-redundant-generator.tst");
gap> f := FreeGroup("a","b","z");; a := f.1;; b := f.2;; z := f.3;;
gap> p := PresentationFpGroup(f/[a^2,b^3,Comm(a,b),z/(a*b^-1),z^2],0);;
gap> TzSubstituteCyclicJoins(p);;
gap> Size(FpGroupPresentation(p));
2
gap> STOP_TEST("cyclic-join-redundant-generator.tst");
