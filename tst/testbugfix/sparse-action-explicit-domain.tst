#@local g,h
gap> START_TEST("sparse-action-explicit-domain");
gap> g:=Group((1,2));; h:=SparseActionHomomorphism(g,[3,2,1],[1,1],OnPoints);;
gap> [HomeEnumerator(UnderlyingExternalSet(h)),Image(h,(1,2))];
[ [ 1, 2 ], (1,2) ]
gap> STOP_TEST("sparse-action-explicit-domain");
