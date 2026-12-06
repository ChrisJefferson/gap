#@local s,t
gap> START_TEST("slp-empty-slot-selection.tst");
gap> s:=StraightLineProgram([[1,2]],1);;
gap> t:=IntermediateResultsOfSLPWithoutOverwrite(s,[]);;
gap> [NrInputsOfStraightLineProgram(t),ResultOfStraightLineProgram(t,[(1,2)])];
[ 1, [  ] ]
gap> STOP_TEST("slp-empty-slot-selection.tst");
