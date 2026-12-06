#@local g,domain,state
gap> START_TEST("blocks-reordered-domain");
gap> g := Group((1,4)(2,3),(1,3)(2,4),(2,4,3),(3,4));;
gap> domain := [4,3,2,1];;
gap> state := Reset(GlobalMersenneTwister,34);;
gap> List(Blocks(g,domain),Set);
[ [ 1, 2, 3, 4 ] ]
gap> Reset(GlobalMersenneTwister,state);;
gap> STOP_TEST("blocks-reordered-domain");
