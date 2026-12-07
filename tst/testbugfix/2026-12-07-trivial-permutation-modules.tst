#@local g, f, ms, rep
gap> START_TEST("2026-12-07-trivial-permutation-modules.tst");
gap> g := GroupByGenerators([], ());; f := GF(4);;
gap> ms := IrreducibleModules(g,f,0);;
gap> [ms[1], List(ms[2], MTX.Dimension), MTX.Generators(ms[2][1])];
[ [  ], [ 1 ], [  ] ]
gap> rep := IrreducibleRepresentations(g,f)[1];; Image(rep,One(g)) = IdentityMat(1,f);
true
gap> STOP_TEST("2026-12-07-trivial-permutation-modules.tst");
