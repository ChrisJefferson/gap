gap> START_TEST("regular-trivial-p-group.tst");
gap> IsRegularPGroup(FreeGroup(0)/[]);
true
gap> IsRegularPGroup(DihedralGroup(8));
false
gap> STOP_TEST("regular-trivial-p-group.tst");
