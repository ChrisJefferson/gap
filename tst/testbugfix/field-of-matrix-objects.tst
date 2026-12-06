#@local a,b
gap> START_TEST("field-of-matrix-objects.tst");
gap> a := NewMatrix(IsPlistMatrixRep,CF(15),2,[[1,E(3)]]);;
gap> b := NewMatrix(IsPlistMatrixRep,CF(15),1,[[E(5)]]);;
gap> FieldOfMatrixList([a,b]) = CF(15);
true
gap> FieldOfMatrixList([NewZeroMatrix(IsPlistMatrixRep,GF(9),0,2)]) = GF(3);
true
gap> STOP_TEST("field-of-matrix-objects.tst");
