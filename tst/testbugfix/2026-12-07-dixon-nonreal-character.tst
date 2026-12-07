#@local g, irr, chi, d
gap> START_TEST("2026-12-07-dixon-nonreal-character.tst");
gap> g := SL(2,3);; irr := IrrDixonSchneider(g);;
gap> chi := First(irr, x -> x[1] = 2 and ForAny(x, y -> y <> ComplexConjugate(y)));;
gap> d := DixonInit(g);; DxIncludeIrreducibles(d, [ValuesOfClassFunction(chi)]);
gap> DixonSplit(d);;
gap> Set(d.irreducibles) = Set(irr, ValuesOfClassFunction);
true
gap> STOP_TEST("2026-12-07-dixon-nonreal-character.tst");
