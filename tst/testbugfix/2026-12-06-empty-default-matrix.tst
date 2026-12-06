#@local f,m
gap> START_TEST("empty-default-matrix");
gap> f:=GF(3);; m:=Matrix(f,[],3);;
gap> List([m,Matrix(f,m),RandomInvertibleMatrix(f,0)],a->[NrRows(a),NrCols(a),BaseDomain(a)=f]);
[ [ 0, 3, true ], [ 0, 3, true ], [ 0, 0, true ] ]
gap> STOP_TEST("empty-default-matrix");
