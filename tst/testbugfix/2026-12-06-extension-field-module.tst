#@local f,g,m,h
gap> START_TEST("extension-field-module");
gap> f:=GF(4);; g:=CyclicGroup(3);; m:=GModuleByMats([[[Z(4)]]],f);;
gap> h:=SplitExtension(g,m);; [IdGroup(h),Size(ModuleOfExtension(h))];
[ [ 12, 3 ], 4 ]
gap> g:=CyclicGroup(2);; m:=GModuleByMats([[[One(f)]]],f);;
gap> [AbelianInvariants(Extension(g,m,[Z(4)])),List(Extensions(g,m),Size)];
[ [ 2, 4 ], [ 8, 8, 8, 8 ] ]
gap> STOP_TEST("extension-field-module");
