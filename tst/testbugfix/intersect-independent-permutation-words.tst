#@local a,b,h
gap> START_TEST("intersect-independent-permutation-words.tst");
gap> a:=GroupWithMemory([(1,2,3,4,5),(3,4,5)]);;
gap> b:=GroupWithMemory([(1,2,3,4),(2,4)]);;
gap> h:=Intersection(a,b);;
gap> Set(h,StripMemory)=Intersection(Set(a,StripMemory),Set(b,StripMemory));
true
gap> STOP_TEST("intersect-independent-permutation-words.tst");
