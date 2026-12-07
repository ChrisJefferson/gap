#@local g, f
gap> START_TEST("2026-12-07-unbounded-absolute-modules.tst");
gap> g := CyclicGroup(5);; f := GF(4);;
gap> SortedList(List(IrreducibleModules(g,f,0)[2], MTX.Dimension));
[ 1, 2, 2 ]
gap> List(AbsolutelyIrreducibleModules(g,f,0)[2], MTX.Dimension);
[ 1 ]
gap> STOP_TEST("2026-12-07-unbounded-absolute-modules.tst");
