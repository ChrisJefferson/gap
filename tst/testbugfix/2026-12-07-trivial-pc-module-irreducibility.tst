#@local g, m
gap> START_TEST("2026-12-07-trivial-pc-module-irreducibility.tst");
gap> g := CyclicGroup(1);; m := IrreducibleModules(g,GF(3),1)[2][1];;
gap> [MTX.Generators(m), MTX.IsIrreducible(m), MTX.IsAbsolutelyIrreducible(m)];
[ [  ], true, true ]
gap> STOP_TEST("2026-12-07-trivial-pc-module-irreducibility.tst");
