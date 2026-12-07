#@local l,b,s
gap> START_TEST("restricted-lie-inherited-powers");
gap> l := JenningsLieAlgebra(CyclicGroup(8));; b := Basis(l);;
gap> s := Subalgebra(l,[b[2],b[3]]);;
gap> PthPowerImage(Basis(s),b[2]) = b[3];
true
gap> l := FullMatrixLieAlgebra(GF(3),2);; b := Basis(l);;
gap> PthPowerImages(b) = List(b,PthPowerImage);
true
gap> STOP_TEST("restricted-lie-inherited-powers");
