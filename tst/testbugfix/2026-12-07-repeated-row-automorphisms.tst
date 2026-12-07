gap> START_TEST("2026-12-07-repeated-row-automorphisms.tst");
gap> MatrixAutomorphisms([[1,2],[2,1],[2,1]]) = Group((1,2));
true
gap> IsTrivial(MatrixAutomorphisms([[1,2],[2,1],[2,1]], [[1,2]], Group(())));
true
gap> STOP_TEST("2026-12-07-repeated-row-automorphisms.tst");
