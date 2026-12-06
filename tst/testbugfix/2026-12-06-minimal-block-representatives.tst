#@local state,g,d
gap> START_TEST("minimal-block-representatives");
gap> g:=Group((1,3,2,4),(2,3));; d:=[3,2,4,1];;
gap> state:=Reset(GlobalMersenneTwister,57);;
gap> Set(RepresentativesMinimalBlocks(g,d),Set);
[ [ 1, 2, 3, 4 ] ]
gap> Reset(GlobalMersenneTwister,state);;
gap> STOP_TEST("minimal-block-representatives");
