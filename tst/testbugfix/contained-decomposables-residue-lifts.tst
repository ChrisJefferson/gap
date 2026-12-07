gap> START_TEST("contained-decomposables-residue-lifts.tst");
gap> ContainedDecomposables([[1,1]],[2,2],[1,3],ReturnTrue);
[ [ 1, 3 ] ]
gap> SortedList(ContainedDecomposables([[1,1]],[2,2],[[1,3],[1,3]],ReturnTrue));
[ [ 1, 1 ], [ 1, 3 ], [ 3, 1 ], [ 3, 3 ] ]
gap> STOP_TEST("contained-decomposables-residue-lifts.tst");
