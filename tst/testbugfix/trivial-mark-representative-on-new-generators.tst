#@local t,prog,g
gap> START_TEST("trivial-mark-representative-on-new-generators.tst");
gap> for prog in [[],StraightLineProgram([[]],1)] do
>      t:=TableOfMarks(CyclicGroup(2));
>      SetStraightLineProgramsTom(t,[prog,[StraightLineProgram([[1,1]],1)]]);
>      g:=RepresentativeTomByGenerators(t,1,[(1,2)]);
>      Print(IsPermGroup(g) and IsTrivial(g),"\n");
>    od;
true
true
gap> STOP_TEST("trivial-mark-representative-on-new-generators.tst");
