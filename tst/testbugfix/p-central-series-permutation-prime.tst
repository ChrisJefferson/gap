#@local g
gap> START_TEST("p-central-series-permutation-prime.tst");
gap> g:=CyclicGroup(IsPermGroup,3);;
gap> List([2,3,5],p -> List(PCentralSeries(g,p),Size));
[ [ 3 ], [ 3, 1 ], [ 3 ] ]
gap> STOP_TEST("p-central-series-permutation-prime.tst");
