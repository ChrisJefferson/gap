#@local g,p,q
gap> START_TEST("is-family-pcgs.tst");
gap> g := CyclicGroup(3);; p := FamilyPcgs(g);;
gap> q := PcgsByPcSequence(FamilyObj(One(g)), [p[1]^-1]);;
gap> List([p,q,Pcgs(SymmetricGroup(3))], IsFamilyPcgs);
[ true, false, false ]
gap> STOP_TEST("is-family-pcgs.tst");
