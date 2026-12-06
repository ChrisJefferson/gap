#@local g,m,c
gap> START_TEST("trivial-module-compatible-pairs");
gap> g:=CyclicGroup(1);; m:=GModuleByMats([],1,GF(4));;
gap> c:=CompatiblePairs(g,m);; Size(c);
3
gap> Size(CompatiblePairs(g,m,TrivialSubgroup(c)));
1
gap> STOP_TEST("trivial-module-compatible-pairs");
