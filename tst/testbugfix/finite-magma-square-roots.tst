#@local m,els
gap> START_TEST("finite-magma-square-roots.tst");
gap> m:=MagmaByMultiplicationTable([[1,2,3],[2,1,1],[3,2,3]]);;
gap> els:=AsSSortedList(m);;
gap> List(els,x->List(SquareRoots(m,x),r->Position(els,r)));
[ [ 1, 2 ], [  ], [ 3 ] ]
gap> STOP_TEST("finite-magma-square-roots.tst");
