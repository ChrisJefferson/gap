#@local t,a
gap> START_TEST("jacobian-ring");
gap> IsJacobianRing(FullMatrixAlgebra(GF(5),1));
false
gap> IsJacobianRing(FullMatrixAlgebra(GF(3),1));
true
gap> t := EmptySCTable(2,Zero(GF(2)));;
gap> SetEntrySCTable(t,1,1,[One(GF(2)),2]);
gap> a := AlgebraByStructureConstants(GF(2),t);;
gap> IsJacobianRing(a);
true
gap> STOP_TEST("jacobian-ring");
