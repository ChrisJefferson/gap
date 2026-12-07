#@local t,a,b,i,p
gap> START_TEST("2026-12-07-nonassociative-ideal-products.tst");
gap> t:=EmptySCTable(3,0);; SetEntrySCTable(t,2,2,[1,3]);; SetEntrySCTable(t,1,3,[1,2]);;
gap> a:=AlgebraByStructureConstants(Rationals,t);; b:=BasisVectors(Basis(a));;
gap> i:=Subalgebra(a,b{[2,3]});; IsTwoSidedIdeal(a,i);
true
gap> List([ProductSpace(i,i),ProductSpace(i,a),ProductSpace(a,i)],p->IsTwoSidedIdeal(a,p));
[ false, false, true ]
gap> STOP_TEST("2026-12-07-nonassociative-ideal-products.tst");
