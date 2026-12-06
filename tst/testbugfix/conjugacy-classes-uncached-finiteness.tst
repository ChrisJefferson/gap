#@local t,g
gap> START_TEST("conjugacy-classes-uncached-finiteness.tst");
gap> t:=GroupByMultiplicationTable([[1,2],[2,1]]);;
gap> g:=Group([AsSSortedList(t)[2]]);;
gap> List(ConjugacyClasses(g),Size);
[ 1, 1 ]
gap> STOP_TEST("conjugacy-classes-uncached-finiteness.tst");
