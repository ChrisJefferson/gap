#@local a,b,h
gap> START_TEST("conjugate-partial-perm-group.tst");
gap> a:=PartialPerm([1,2,3],[2,1,3]);; b:=PartialPerm([1,2,3],[2,3,1]);;
gap> h:=Group([a]);;
gap> ConjugateGroup(h,b)=Group([b^-1*a*b]);
true
gap> STOP_TEST("conjugate-partial-perm-group.tst");
