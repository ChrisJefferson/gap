#@local g
gap> START_TEST("intransitive-suborbits");
gap> g:=Group((1,2),(3,4));; StabChainMutable(g);;
gap> Set(ApproximateSuborbitsStabilizerPermGroup(g,1),Set);
[ [ 1 ], [ 2 ] ]
gap> STOP_TEST("intransitive-suborbits");
