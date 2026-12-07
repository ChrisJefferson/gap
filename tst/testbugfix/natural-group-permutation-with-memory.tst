#@local g
gap> START_TEST("natural-group-permutation-with-memory.tst");
gap> g:=GroupWithMemory([(1,2,3,4,5,6,7,8),(2,8)(3,7)(4,6)]);;
gap> DoSnAnGiantTest(g,[1..8]);
fail
gap> STOP_TEST("natural-group-permutation-with-memory.tst");
