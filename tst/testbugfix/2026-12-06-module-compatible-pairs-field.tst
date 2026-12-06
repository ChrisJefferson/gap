#@local f,g,m
gap> START_TEST("module-compatible-pairs-field");
gap> f:=GF(4);; g:=CyclicGroup(2);;
gap> m:=GModuleByMats([[[1,1],[0,1]]*One(f)],f);;
gap> Size(CompatiblePairs(g,m));
12
gap> STOP_TEST("module-compatible-pairs-field");
