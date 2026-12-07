#@local f,m,q
gap> START_TEST("2026-12-07-meataxe-quadratic-line.tst");
gap> for f in [GF(2),GF(4)] do
>      m:=GModuleByMats([IdentityMat(1,f)],f);
>      q:=MTX.InvariantQuadraticForm(m);
>      Print(q<>fail and not IsZero(q)," ",MTX.OrthogonalSign(m),"\n");
>    od;
true 0
true 0
gap> MTX.InvariantQuadraticForm(GModuleByMats([[[Z(4)]]],GF(4)));
fail
gap> STOP_TEST("2026-12-07-meataxe-quadratic-line.tst");
