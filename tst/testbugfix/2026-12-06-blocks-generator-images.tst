#@local g,x
gap> START_TEST("blocks-generator-images");
gap> g := CyclicGroup(4);; x := GeneratorsOfGroup(g)[1];;
gap> Blocks(g,[1..4],[x],[(1,2,3,4)],OnPoints);
[ [ 1, 3 ], [ 2, 4 ] ]
gap> STOP_TEST("blocks-generator-images");
