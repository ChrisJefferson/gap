#@local f,l,z,a
gap> START_TEST("identity-in-trivial-adjoint-action");
gap> f := GF(3);; l := FullMatrixLieAlgebra(f,2);; z := Subalgebra(l,[]);;
gap> a := AdjointAssociativeAlgebra(l,z);;
gap> [Dimension(a),IdentityMat(4,f) in a];
[ 1, true ]
gap> a := AdjointAssociativeAlgebra(z,z);;
gap> [Dimension(a),NrRows(One(a)),NrCols(One(a))];
[ 0, 0, 0 ]
gap> STOP_TEST("identity-in-trivial-adjoint-action");
