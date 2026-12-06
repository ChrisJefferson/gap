#@local f,a,m
gap> START_TEST("meataxe-matrix-objects");
gap> f:=GF(2);; a:=NewMatrix(IsPlistMatrixRep,f,2,[[0,1],[1,1]]*One(f));;
gap> m:=NaturalGModule(Group(a),f);;
gap> [MTX.IsIrreducible(m),MTX.IsAbsolutelyIrreducible(m),MTX.DegreeSplittingField(m)];
[ true, false, 2 ]
gap> STOP_TEST("meataxe-matrix-objects");
