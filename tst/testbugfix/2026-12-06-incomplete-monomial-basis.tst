#@local v,b
gap> START_TEST("incomplete-monomial-basis");
gap> v:=ExteriorPower(GF(2)^3,2);; b:=BasisVectors(Basis(v));;
gap> List([[b[1],b[2]],Reversed(b)],xs->Basis(v,xs)=fail);
[ true, false ]
gap> STOP_TEST("incomplete-monomial-basis");
