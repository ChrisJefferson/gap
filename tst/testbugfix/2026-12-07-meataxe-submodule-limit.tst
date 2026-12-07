#@local f,m,n
gap> START_TEST("2026-12-07-meataxe-submodule-limit.tst");
gap> f:=GF(2);; m:=GModuleByMats([IdentityMat(1,f)],f);; n:=GModuleByMats([IdentityMat(2,f)],f);;
gap> List([1,2,4],k->Length(SMTX.MinimalSubGModules(m,n,k)));
[ 1, 2, 3 ]
gap> STOP_TEST("2026-12-07-meataxe-submodule-limit.tst");
