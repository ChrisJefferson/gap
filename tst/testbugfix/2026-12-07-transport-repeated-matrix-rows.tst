#@local a, b, t
gap> START_TEST("2026-12-07-transport-repeated-matrix-rows.tst");
gap> a := [[1,0],[1,0],[0,1]];; b := [[0,1],[1,0],[0,1]];;
gap> t := TransformingPermutations(a,b);;
gap> [t.columns, t.group = Group((1,2)), Permuted(List(a,x->Permuted(x,t.columns)),t.rows) = b];
[ (1,2), true, true ]
gap> TransformingPermutations([[0],[0],[1]], [[0],[1],[1]]);
fail
gap> STOP_TEST("2026-12-07-transport-repeated-matrix-rows.tst");
