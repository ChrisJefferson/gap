#@local l,z
gap> START_TEST("zero-degree-lie-algebra");
gap> l:=FullMatrixLieAlgebra(GF(3),0);; z:=Zero(l);;
gap> [IsLieAlgebra(l),Dimension(l),DimensionsMat(z),z*z=z,z in l,AsList(l)=[z]];
[ true, 0, [ 0, 0 ], true, true, true ]
gap> STOP_TEST("zero-degree-lie-algebra");
