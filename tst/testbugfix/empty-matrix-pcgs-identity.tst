#@local g,p,z
gap> START_TEST("empty-matrix-pcgs-identity.tst");
gap> g := GL(2,2);; p := Pcgs(g);;
gap> z := InducedPcgsByGenerators(p,[]);; OneOfPcgs(z) = One(g);
true
gap> z := ModuloPcgs(g,g);; PcElementByExponents(z,[]) = One(g);
true
gap> STOP_TEST("empty-matrix-pcgs-identity.tst");
