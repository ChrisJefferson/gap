#@local g
gap> START_TEST("fixed-point-suborbits");
gap> g:=Group([],());; ApproximateSuborbitsStabilizerPermGroup(g,5);
[ [ 5 ] ]
gap> StabChainMutable(g);; ApproximateSuborbitsStabilizerPermGroup(g,5);
[ [ 5 ] ]
gap> STOP_TEST("fixed-point-suborbits");
