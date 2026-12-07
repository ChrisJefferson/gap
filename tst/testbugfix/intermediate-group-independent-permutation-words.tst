#@local g,u,h
gap> START_TEST("intermediate-group-independent-permutation-words.tst");
gap> g:=GroupWithMemory([(1,2,3,4),(1,2)]);; u:=GroupWithMemory([(2,4)]);;
gap> h:=IntermediateGroup(g,u);;
gap> IsSubgroup(g,h) and IsSubgroup(h,u) and Size(u)<Size(h) and Size(h)<Size(g);
true
gap> STOP_TEST("intermediate-group-independent-permutation-words.tst");
