gap> START_TEST("recognize-zero-groups");
gap> List([[[1]], [[1,1],[1,2]], [[1,1],[1,1]], [[1,2],[2,1]]],
>         t->IsZeroGroup(SemigroupByMultiplicationTable(t)));
[ false, true, false, false ]
gap> STOP_TEST("recognize-zero-groups");
