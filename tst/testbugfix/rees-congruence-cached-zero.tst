#@local s,f,before
gap> START_TEST("rees-congruence-cached-zero");
gap> s:=SemigroupByMultiplicationTable([[1,2],[2,1]]);;
gap> f:={}->IsReesCongruence(SemigroupCongruenceByGeneratingPairs(s,[]));;
gap> before:=f();; MultiplicativeZero(s);
fail
gap> f()=before;
true
gap> STOP_TEST("rees-congruence-cached-zero");
