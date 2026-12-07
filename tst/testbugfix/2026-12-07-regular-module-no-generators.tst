#@local g, r
gap> START_TEST("2026-12-07-regular-module-no-generators.tst");
gap> g := GroupByGenerators([], ());; r := RegularModule(g, GF(3));;
gap> [r[1], MTX.Dimension(r[2]), MTX.Generators(r[2])];
[ [  ], 1, [  ] ]
gap> STOP_TEST("2026-12-07-regular-module-no-generators.tst");
