#@local g,b
gap> START_TEST("blocks-permutation-with-memory.tst");
gap> g:=GroupWithMemory([(1,2,3,4),(2,4)]);; b:=Set(Blocks(g,[1..4]),Set);;
gap> b;
[ [ 1, 3 ], [ 2, 4 ] ]
gap> STOP_TEST("blocks-permutation-with-memory.tst");
