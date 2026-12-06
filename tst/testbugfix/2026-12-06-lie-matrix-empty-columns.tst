#@local mat
gap> START_TEST("lie-matrix-empty-columns");
gap> mat:=LieObject(NewZeroMatrix(IsPlistMatrixRep,Rationals,0,3));;
gap> [NumberColumns(mat),DimensionsMat(mat)];
[ 3, [ 0, 3 ] ]
gap> STOP_TEST("lie-matrix-empty-columns");
