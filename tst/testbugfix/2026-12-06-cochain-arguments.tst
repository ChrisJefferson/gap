#@local l,v,b,c
gap> START_TEST("cochain-arguments");
gap> l:=SimpleLieAlgebra("A",1,Rationals);; v:=AdjointModule(l);; b:=Basis(l);;
gap> c:=Basis(CochainSpace(v,2))[1];;
gap> ValueCochain(c,[b[1],b[2]])=ValueCochain(c,b[1],b[2]);
true
gap> c:=Basis(CochainSpace(v,1))[1];; ValueCochain(c,[b[1]])=ValueCochain(c,b[1]);
true
gap> STOP_TEST("cochain-arguments");
