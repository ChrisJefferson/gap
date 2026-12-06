#@local g,b,t,p
gap> START_TEST("kuk-orbit-indices.tst");
gap> g := Group((1,2,3));; t := Group(());;
gap> b := GroupHomomorphismByImages(g,t,[(1,2,3)],[()]);;
gap> KuKGenerators(g,b,IdentityMapping(g));
[ (1,2,3) ]
gap> g := Group((4,7));; t := TrivialSubgroup(g);;
gap> KuKGenerators(g,IdentityMapping(g),IdentityMapping(t));
[ (1,2) ]
gap> STOP_TEST("kuk-orbit-indices.tst");
