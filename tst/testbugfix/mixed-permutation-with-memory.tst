#@local w,g
gap> START_TEST("mixed-permutation-with-memory.tst");
gap> w:=GeneratorsWithMemory([(1,2)])[1];;
gap> [IsIdenticalObj(w*(),w),IsIdenticalObj(()*w,w)];
[ true, true ]
gap> [w*(2,3),(2,3)*w];
[ (1,3,2), (1,2,3) ]
gap> g:=GroupWithMemory(AlternatingGroup(4));;
gap> Set(NthRootsInGroup(g,One(g),2))=Set(Filtered(AsList(g),x->IsOne(x^2)));
true
gap> STOP_TEST("mixed-permutation-with-memory.tst");
