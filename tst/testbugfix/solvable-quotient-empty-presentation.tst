#@local g,f
gap> START_TEST("solvable-quotient-empty-presentation.tst");
gap> g:=FreeGroup(0)/[];; f:=EpimorphismSolvableQuotient(g,8);;
gap> Size(Range(f))=1 and Image(f,One(g))=One(Range(f));
true
gap> STOP_TEST("solvable-quotient-empty-presentation.tst");
