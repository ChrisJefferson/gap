#@local p,t,v,x
gap> START_TEST("zeroth-power-monomial");
gap> for p in [ExteriorPower,SymmetricPower] do
>      t:=p(Rationals^2,0);; v:=Basis(t)[1];;
>      x:=ObjByExtRep(FamilyObj(v),ExtRepOfObj(2*v));;
>      Print([x=2*v,Coefficients(Basis(t),x)]," ",x,"\n");
>    od;
[ true, [ 2 ] ] 2
[ true, [ 2 ] ] 2
gap> STOP_TEST("zeroth-power-monomial");
