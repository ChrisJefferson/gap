#@local f,g
gap> START_TEST("low-index-excluded-identity.tst");
gap> f := FreeGroup("a");; g := f/[f.1^3];;
gap> LowIndexSubgroupsFpGroup(g,3,[One(f)]);
[  ]
gap> List(LowIndexSubgroupsFpGroup(g,3,[f.1]),u -> Index(g,u));
[ 3 ]
gap> STOP_TEST("low-index-excluded-identity.tst");
