#@local g,w,s
gap> START_TEST("sift-independent-permutation-words.tst");
gap> g:=GroupWithMemory([(1,2,3),(2,3)]);;
gap> w:=GeneratorsWithMemory([(1,2),(1,4)]);;
gap> List(w,p->p in g);
[ true, false ]
gap> s:=StabChain(g);;
gap> [IsOne(SiftedPermutation(s,w[1])),IsObjWithMemory(SiftedPermutation(s,g.1))];
[ true, true ]
gap> STOP_TEST("sift-independent-permutation-words.tst");
