#@local r,s,h,x,a,b
gap> START_TEST("ring-relation-cokernel-ideal.tst");
gap> r:=SmallRing(2,1);; s:=SmallRing(4,7);; x:=r.1;; a:=s.1;; b:=s.2;;
gap> a*b=b;
true
gap> h:=RingGeneralMappingByImages(r,s,[Zero(r),x],[a,b]);;
gap> Set(CoKernelOfAdditiveGeneralMapping(h))=Set(s);
true
gap> h:=RingGeneralMappingByImages(r,s,[Zero(r)],[a]);;
gap> Set(CoKernelOfAdditiveGeneralMapping(h))=Set([Zero(s),a]);
true
gap> STOP_TEST("ring-relation-cokernel-ideal.tst");
