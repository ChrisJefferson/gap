#@local g
gap> START_TEST("independent-exponents-empty-basis.tst");
gap> g:=FreeGroup(0)/[];; IsAbelian(g);;
gap> IndependentGeneratorExponents(g,One(g));
[  ]
gap> STOP_TEST("independent-exponents-empty-basis.tst");
