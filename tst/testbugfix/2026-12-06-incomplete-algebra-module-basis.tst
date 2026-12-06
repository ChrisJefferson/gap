#@local a,m,b
gap> START_TEST("incomplete-algebra-module-basis");
gap> a:=FullMatrixAlgebra(GF(3),2);; m:=RightAlgebraModule(a,\*,GF(3)^2);;
gap> b:=BasisVectors(Basis(m));;
gap> List([[b[1]],Reversed(b),[b[2],b[2]]],v->Basis(m,v)=fail);
[ true, false, true ]
gap> STOP_TEST("incomplete-algebra-module-basis");
