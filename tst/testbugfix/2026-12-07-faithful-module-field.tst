#@local f,a,m,x
gap> START_TEST("faithful-module-field");
gap> for f in [GF(3), GF(4)] do
>      a := AlgebraByStructureConstants(f, EmptySCTable(1, Zero(f)));
>      m := FaithfulModule(a);
>      x := MatrixOfAction(Basis(m), Basis(a)[1]);
>      Print(LeftActingDomain(m) = f and not IsZero(x) and IsZero(x^2), "\n");
>    od;
true
true
gap> STOP_TEST("faithful-module-field");
