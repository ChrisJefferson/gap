#@local l,x,k,a,m
gap> START_TEST("adjoint-algebra-higher-powers");
gap> l := FullMatrixLieAlgebra(Rationals,3);;
gap> x := LieObject(DiagonalMat([0,1,3]));; k := Subalgebra(l,[x]);;
gap> a := AdjointAssociativeAlgebra(l,k);; m := AdjointMatrix(Basis(l),x);;
gap> [Dimension(a),m^3 in a];
[ 7, true ]
gap> STOP_TEST("adjoint-algebra-higher-powers");
