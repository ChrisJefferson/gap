#@local f,p
gap> START_TEST("is-family-parent-pcgs.tst");
gap> f := FamilyPcgs(CyclicGroup(3));; p := Pcgs(SymmetricGroup(3));;
gap> List([f,p], a -> IsParentPcgsFamilyPcgs(InducedPcgsByGenerators(a,[])));
[ true, false ]
gap> STOP_TEST("is-family-parent-pcgs.tst");
