#@local r,x,z,h
gap> START_TEST("2026-12-06-ring-map-redundant-generators.tst");
gap> r:=SmallRing(2,2);; x:=One(r);; z:=Zero(r);;
gap> RingHomomorphismByImages(r,r,[x,x],[x,z]);
fail
gap> h:=RingGeneralMappingByImages(r,r,[x,z],[x,x]);;
gap> [IsSingleValued(h),Size(CoKernelOfAdditiveGeneralMapping(h))];
[ false, 2 ]
gap> h:=RingHomomorphismByImages(r,r,[x,x],[x,x]);; Image(h,x)=x;
true
gap> STOP_TEST("2026-12-06-ring-map-redundant-generators.tst");
