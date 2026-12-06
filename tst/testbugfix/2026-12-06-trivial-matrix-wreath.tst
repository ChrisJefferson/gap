#@local a,b,w
gap> START_TEST("trivial-matrix-wreath");
gap> a := TrivialSubgroup(GL(2,3));; b := Group((1,2));;
gap> w := WreathProduct(a,b);;
gap> [DimensionOfMatrixGroup(w), Image(Projection(w), Image(Embedding(w,3), b.1))];
[ 4, (1,2) ]
gap> w := WreathProduct(a, Group(()));;
gap> [DimensionOfMatrixGroup(w), HasWreathProductInfo(a)];
[ 2, false ]
gap> STOP_TEST("trivial-matrix-wreath");
