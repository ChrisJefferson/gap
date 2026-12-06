#@local g
gap> START_TEST("rrs-zero-generators");
gap> g:=FreeGroup(0)/[];;
gap> AbelianInvariantsSubgroupFpGroupRrs(g,[]);
[  ]
gap> Size(FpGroupPresentation(PresentationNormalClosureRrs(g,g)));
1
gap> STOP_TEST("rrs-zero-generators");
