#@local f,m
gap> START_TEST("monomial-matrix-objects");
gap> f := GF(3);; m := NewMatrix(IsPlistMatrixRep, f, 2, [[0,1],[2,0]]*One(f));;
gap> IsMonomialMatrix(m);
true
gap> m[2,2] := One(f);; IsMonomialMatrix(m);
false
gap> STOP_TEST("monomial-matrix-objects");
