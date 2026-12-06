#@local g
gap> START_TEST("abelian-fp-empty-relators-generators.tst");
gap> g:=FreeGroup(1)/[];; IsAbelian(g);;
gap> IsIdenticalObj(FamilyObj(IndependentGeneratorsOfAbelianGroup(g)[1]),FamilyObj(g.1));
true
gap> STOP_TEST("abelian-fp-empty-relators-generators.tst");
