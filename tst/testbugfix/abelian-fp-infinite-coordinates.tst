#@local f,g,gens
gap> START_TEST("abelian-fp-infinite-coordinates.tst");
gap> f:=FreeGroup(2);; g:=f/[Comm(f.1,f.2),(f.1*f.2)^6];; IsAbelian(g);;
gap> gens:=IndependentGeneratorsOfAbelianGroup(g);;
gap> IndependentGeneratorExponents(g,gens[1]^-7*gens[2]*gens[3]^2);
[ -7, 1, 2 ]
gap> STOP_TEST("abelian-fp-infinite-coordinates.tst");
