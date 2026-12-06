#@local s,e
gap> START_TEST("one-sided-congruence-generators");
gap> s:=SemigroupByMultiplicationTable([[1,1,1],[1,2,3],[1,2,3]]);;
gap> e:=AsSSortedList(s);;
gap> List([LeftSemigroupCongruenceByGeneratingPairs,RightSemigroupCongruenceByGeneratingPairs],
>         f->Length(ImagesElm(f(s,[[e[1],e[2]]]),e[1])));
[ 2, 3 ]
gap> STOP_TEST("one-sided-congruence-generators");
