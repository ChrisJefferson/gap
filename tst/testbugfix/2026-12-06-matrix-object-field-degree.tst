#@local f,a,g
gap> START_TEST("matrix-object-field-degree");
gap> f:=GF(16);; a:=NewMatrix(IsPlistMatrixRep,f,2,[[Z(4),Z(2)],[0*Z(2),Z(4)]]);;
gap> [DegreeFFE(a),DegreeFFE(RowsOfMatrix(a)[1]),FieldOfMatrixGroup(Group(a))];
[ 2, 2, GF(2^2) ]
gap> DegreeFFE(ZeroMatrix(0,3,a));
1
gap> STOP_TEST("matrix-object-field-degree");
