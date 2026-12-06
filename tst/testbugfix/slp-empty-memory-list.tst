#@local s
gap> START_TEST("slp-empty-memory-list.tst");
gap> s:=SLPOfElms([]);;
gap> [ResultOfStraightLineProgram(s,[]),ResultOfStraightLineProgram(s,[(1,2)])];
[ [  ], [  ] ]
gap> STOP_TEST("slp-empty-memory-list.tst");
