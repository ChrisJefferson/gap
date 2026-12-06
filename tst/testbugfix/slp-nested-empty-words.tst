gap> START_TEST("slp-nested-empty-words.tst");
gap> List([[[[],1]],[[[]]],[[[1,1],[]]],[[]]],lines->StraightLineProgram(lines,1)=fail);
[ true, true, true, false ]
gap> STOP_TEST("slp-nested-empty-words.tst");
