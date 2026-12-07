#@local g, phi
gap> START_TEST("p-quotient-small-finite-group.tst");
gap> g := Group((1,2));;
gap> phi := EpimorphismPGroup(g,3);;
gap> [ Size(Image(phi)), KernelOfMultiplicativeGeneralMapping(phi) = g ];
[ 1, true ]
gap> Size(Image(EpimorphismPGroup(g,2)));
2
gap> Size(Image(EpimorphismPGroup(TrivialGroup(),2)));
1
gap> STOP_TEST("p-quotient-small-finite-group.tst");
