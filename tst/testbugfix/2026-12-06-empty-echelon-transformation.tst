#@local f,m,t
gap> START_TEST("empty-echelon-transformation");
gap> f:=GF(3);; m:=NewMatrix(IsGenericMatrixRep,f,2,[]);;
gap> t:=SemiEchelonMatTransformation(m);;
gap> [t.heads,t.vectors,t.coeffs,t.relations];
[ [ 0, 0 ], [  ], [  ], [  ] ]
gap> STOP_TEST("empty-echelon-transformation");
