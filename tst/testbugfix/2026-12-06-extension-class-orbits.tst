#@local f,g,m,d,p,c
gap> START_TEST("extension-class-orbits");
gap> f:=GF(5);; g:=CyclicGroup(5);; m:=GModuleByMats([[[One(f)]]],f);;
gap> d:=DirectProduct(AutomorphismGroup(g),GL(1,f));; p:=CompatiblePairs(g,m,d);;
gap> c:=SubgroupNC(p,[ImagesRepresentative(Embedding(d,2),-One(GL(1,f)))]);;
gap> List([TrivialSubgroup(p),c,p],x->Length(ExtensionRepresentatives(g,m,x)));
[ 5, 3, 2 ]
gap> STOP_TEST("extension-class-orbits");
