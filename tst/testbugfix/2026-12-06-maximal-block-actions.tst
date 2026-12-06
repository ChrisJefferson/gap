#@local g,x,domain,act
gap> START_TEST("maximal-block-actions");
gap> g := Group((9,10,11,12,13,14,15,16));; x := g.1;;
gap> domain := List([1..8], i -> [i]);;
gap> act := {pair,p} -> [pair[1]^p];;
gap> Set(MaximalBlocks(g,domain,[x],[(1,2,3,4,5,6,7,8)],act),Set);
[ [ [ 1 ], [ 3 ], [ 5 ], [ 7 ] ], [ [ 2 ], [ 4 ], [ 6 ], [ 8 ] ] ]
gap> STOP_TEST("maximal-block-actions");
