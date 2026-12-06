#@local gens
gap> START_TEST("slp-missing-operands.tst");
gap> gens:=["a","b"];;
gap> List(["a^-","a^b","(a)^-","(a)^b","()b","()^2"],s->StraightLineProgram(s,gens)=fail);
[ true, true, true, true, true, true ]
gap> ResultOfStraightLineProgram(StraightLineProgram("(a)^0b",gens),[(1,2),(2,3)]);
(2,3)
gap> STOP_TEST("slp-missing-operands.tst");
