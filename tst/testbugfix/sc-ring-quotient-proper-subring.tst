#@local r,s,i,h
gap> START_TEST("sc-ring-quotient-proper-subring.tst");
gap> r:=SmallRing(8,3);; s:=Subring(r,[2*r.1]);; i:=Subring(s,[4*r.1]);;
gap> h:=NaturalHomomorphismByIdeal(s,i);;
gap> [Size(Range(h)),Set(KernelOfAdditiveGeneralMapping(h))=Set(i),IsZero(Image(h,2*r.1))];
[ 2, true, false ]
gap> Size(Range(NaturalHomomorphismByIdeal(s,s)));
1
gap> STOP_TEST("sc-ring-quotient-proper-subring.tst");
