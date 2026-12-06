#@local f,x,h,r,s,y
gap> START_TEST("finite-ring-homomorphism-by-images.tst");
gap> f:=GF(4);; x:=Z(4);; h:=RingHomomorphismByImages(f,f,[x],[x^2]);;
gap> ForAll(f,a->Image(h,a)=a^2 and PreImagesRepresentative(h,a^2)=a);
true
gap> RingHomomorphismByImages(f,f,[x,x],[x,x^2]);
fail
gap> r:=Integers mod 4;; s:=GF(2);; y:=One(r);;
gap> h:=RingGeneralMappingByImages(r,s,[y],[One(s)]);;
gap> [Set(KernelOfAdditiveGeneralMapping(h))=Set([Zero(r),2*y]),IsRing(ImagesSource(h))];
[ true, true ]
gap> STOP_TEST("finite-ring-homomorphism-by-images.tst");
