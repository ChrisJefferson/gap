#@local n,g,gens
gap> START_TEST("dicyclic-matrix-extension.tst");
gap> for n in [8,20] do
>      g := DicyclicGroup(IsMatrixGroup,GF(9),n);
>      gens := GeneratorsOfGroup(g);
>      Print([Size(Group(gens)), Order(gens[2]), gens[2]^gens[1]=gens[2]^-1], "\n");
>    od;
[ 8, 4, true ]
[ 20, 10, true ]
gap> STOP_TEST("dicyclic-matrix-extension.tst");
