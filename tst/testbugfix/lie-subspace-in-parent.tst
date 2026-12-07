#@local l,b,u,s
gap> START_TEST("lie-subspace-in-parent");
gap> l := FullMatrixLieAlgebra(GF(3),2);; b := Basis(l);;
gap> u := Subspace(l,[b[2],b[3]]);; s := Subalgebra(l,[b[2]]);;
gap> List([u,s], x -> [Dimension(LieNormalizerInParent(x)),
>                       Dimension(LieCentralizerInParent(x))]);
[ [ 2, 1 ], [ 3, 2 ] ]
gap> STOP_TEST("lie-subspace-in-parent");
