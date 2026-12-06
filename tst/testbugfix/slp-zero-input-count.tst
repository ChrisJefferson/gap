gap> START_TEST("slp-zero-input-count.tst");
gap> [StraightLineProgram([[1,1]],0)=fail,StraightLineProgram([[1,1]],1)=fail];
[ true, false ]
gap> NrInputsOfStraightLineProgram(StraightLineProgram([[]],0));
0
gap> STOP_TEST("slp-zero-input-count.tst");
