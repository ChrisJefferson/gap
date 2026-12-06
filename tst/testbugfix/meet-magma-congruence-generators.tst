#@local s,e,a,b,m
gap> START_TEST("meet-magma-congruence-generators");
gap> s:=SemigroupByMultiplicationTable([[1,2],[2,1]]);; e:=AsSSortedList(s);;
gap> a:=SemigroupCongruenceByGeneratingPairs(s,[e]);;
gap> b:=SemigroupCongruenceByGeneratingPairs(s,[Reversed(e)]);;
gap> m:=MeetSemigroupCongruences(a,b);; Size(ImagesElm(m,e[1]));
2
gap> STOP_TEST("meet-magma-congruence-generators");
