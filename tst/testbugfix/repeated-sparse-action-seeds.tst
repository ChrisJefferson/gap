#@local g,h
gap> START_TEST("repeated-sparse-action-seeds");
gap> g:=Group((1,2));; h:=SortedSparseActionHomomorphism(g,[2,1,2],OnPoints);;
gap> [List(HomeEnumerator(UnderlyingExternalSet(h))),Image(h,(1,2))];
[ [ 1, 2 ], (1,2) ]
gap> STOP_TEST("repeated-sparse-action-seeds");
