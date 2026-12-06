#@local f,m,a
gap> START_TEST("module-radical-automorphisms");
gap> f:=GF(4);; m:=GModuleByMats([[[1,1],[0,1]]*One(f)],f);;
gap> a:=MTX.ModuleAutomorphisms(m);;
gap> [Size(a),Size(Group(GeneratorsOfGroup(a)))];
[ 12, 12 ]
gap> STOP_TEST("module-radical-automorphisms");
