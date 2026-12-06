#@local g,m
gap> START_TEST("trivial-pc-coboundaries");
gap> g:=CyclicGroup(1);; m:=GModuleByMats([],2,GF(3));;
gap> [TwoCoboundaries(g,m),Dimension(Range(TwoCohomology(g,m).cohom))];
[ [  ], 0 ]
gap> STOP_TEST("trivial-pc-coboundaries");
