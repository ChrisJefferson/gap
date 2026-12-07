#@local l,b,c
gap> START_TEST("restricted-lie-basis-powers");
gap> l := JenningsLieAlgebra(CyclicGroup(4));; b := Basis(l);;
gap> c := Basis(l,[b[1]+b[2],b[2]]);;
gap> PthPowerImages(c) = [b[2],Zero(l)];
true
gap> PthPowerImage(c,b[1]) = b[2];
true
gap> STOP_TEST("restricted-lie-basis-powers");
