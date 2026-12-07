#@local g,x,h
gap> START_TEST("sliced-permutation-with-memory.tst");
gap> g:=GroupWithMemory([(1,2,3,4,5,6,7,8),(2,8)(3,7)(4,6)]);;
gap> AsSSortedList(g);; x:=g.1^2;; h:=RepresentativeAction(g,x,x^-1);;
gap> IsObjWithMemory(h) and x^h=x^-1;
true
gap> STOP_TEST("sliced-permutation-with-memory.tst");
