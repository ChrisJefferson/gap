#@local m,e
gap> START_TEST("meataxe-zero-composition-factors.tst");
gap> m:=GModuleByMats([],0,GF(2));;
gap> [MTX.CollectedFactors(m),MTX.CompositionFactors(m),MTX.BasesCompositionSeries(m),MTX.BasesSubmodules(m)];
[ [  ], [  ], [ [  ] ], [ [  ] ] ]
gap> e:=IdentityMat(2,GF(2));; MTX.BasesMinimalSupermodules(GModuleByMats([e],GF(2)),e);
[  ]
gap> STOP_TEST("meataxe-zero-composition-factors.tst");
