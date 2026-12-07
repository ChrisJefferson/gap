#@local q,b,rows,m
gap> START_TEST("scaled-add-matrix");
gap> q := QuaternionAlgebra(Rationals);; b := BasisVectors(Basis(q));;
gap> rows := [[b[2]]];; m := NewMatrix(IsPlistMatrixRep,q,1,rows);;
gap> AddMatrix(m,m,b[3]);; AddMatrix(rows,rows,b[3]);;
gap> m[1,1] = b[2]+b[4] and rows[1,1] = m[1,1];
true
gap> STOP_TEST("scaled-add-matrix");
