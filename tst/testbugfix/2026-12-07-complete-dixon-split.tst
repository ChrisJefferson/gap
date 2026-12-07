#@local g, irr, d
gap> START_TEST("2026-12-07-complete-dixon-split.tst");
gap> g := SymmetricGroup(4);; irr := IrrDixonSchneider(g);; d := DixonInit(g);;
gap> DxIncludeIrreducibles(d, List(irr, ValuesOfClassFunction));
gap> [BestSplittingMatrix(d), DixonSplit(d), DixonSplit(d, 2)];
[ fail, fail, fail ]
gap> Set(DixontinI(d)) = Set(irr);
true
gap> g := DihedralGroup(18);; Length(IrrDixonSchneider(g)) = NrConjugacyClasses(g);
true
gap> STOP_TEST("2026-12-07-complete-dixon-split.tst");
