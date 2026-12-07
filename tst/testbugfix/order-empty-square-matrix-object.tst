gap> START_TEST("order-empty-square-matrix-object.tst");
gap> List([GF(2),Rationals], f -> Order(NewMatrix(IsPlistMatrixRep,f,0,[])));
[ 1, 1 ]
gap> STOP_TEST("order-empty-square-matrix-object.tst");
