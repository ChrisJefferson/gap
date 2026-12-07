#@local g,l,b
gap> START_TEST("restricted-p-central-lie-algebra");
gap> g := DihedralGroup(16);;
gap> [IsRestrictedLieAlgebra(PCentralLieAlgebra(g)),
>     IsRestrictedLieAlgebra(JenningsLieAlgebra(g))];
[ false, true ]
gap> l := PCentralLieAlgebra(CyclicGroup(4));; b := Basis(l);;
gap> PthPowerImage(b[1]) = b[2];
true
gap> STOP_TEST("restricted-p-central-lie-algebra");
