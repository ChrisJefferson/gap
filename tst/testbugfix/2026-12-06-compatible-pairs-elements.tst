#@local f,g,m,d,p
gap> START_TEST("compatible-pairs-elements");
gap> f:=GF(3);; g:=CyclicGroup(3);; m:=GModuleByMats([[[One(f)]]],f);;
gap> d:=DirectProduct(AutomorphismGroup(g),GL(1,f));; p:=CompatiblePairs(g,m,d);;
gap> [IsGroupOfAutomorphismsFiniteGroup(p),Length(AsList(p)),IsSubgroup(d,p)];
[ false, 4, true ]
gap> STOP_TEST("compatible-pairs-elements");
