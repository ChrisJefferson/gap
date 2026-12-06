#@local l,v,a,b
gap> START_TEST("cochain-equality");
gap> l:=SimpleLieAlgebra("A",1,Rationals);; v:=AdjointModule(l);;
gap> a:=Zero(CochainSpace(v,1));; b:=Zero(CochainSpace(v,2));;
gap> [a=b, a=Cochain(v,1,ExtRepOfObj(a))];
[ false, true ]
gap> STOP_TEST("cochain-equality");
