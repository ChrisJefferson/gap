gap> START_TEST("gaussian-irreducibles");
gap> List([0,E(4),1+E(4),2,3], x -> IsIrreducibleRingElement(GaussianIntegers,x));
[ false, false, true, false, true ]
gap> STOP_TEST("gaussian-irreducibles");
