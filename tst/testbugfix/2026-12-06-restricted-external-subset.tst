#@local g,u,x
gap> START_TEST("restricted-external-subset");
gap> g:=Group((1,2));; u:=TrivialSubgroup(g);;
gap> x:=ExternalOrbit(g,[1,2,3],1,OnPoints);;
gap> Set(Orbits(RestrictedExternalSet(x,u)),Set);
[ [ 1 ], [ 2 ] ]
gap> STOP_TEST("restricted-external-subset");
