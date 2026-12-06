#@local a,v,w,rows,b
gap> START_TEST("algebra-module-delegate-basis.tst");
gap> a := FullMatrixAlgebra(GF(2),2);;
gap> v := LeftAlgebraModule(a,\*,a);; w := LeftAlgebraModule(a,\^,v);;
gap> rows := Reversed(BasisVectors(Basis(w)));; b := BasisNC(w,rows);;
gap> LinearCombination(b,Coefficients(b,rows[1])) = rows[1];
true
gap> # Constructing the delegate basis need not enumerate the underlying module.
gap> HasNiceFreeLeftModuleInfo(UnderlyingLeftModule(b!.delegateBasis));
false
gap> STOP_TEST("algebra-module-delegate-basis.tst");
