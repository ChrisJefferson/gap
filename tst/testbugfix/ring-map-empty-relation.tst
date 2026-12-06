#@local r,s,h
gap> START_TEST("ring-map-empty-relation.tst");
gap> r:=SmallRing(2,2);; s:=SmallRing(3,2);;
gap> h:=RingGeneralMappingByImages(r,s,[],[]);;
gap> [Set(ImagesSource(h)),Set(PreImagesRange(h))]=[[Zero(s)],[Zero(r)]];
true
gap> [IsSingleValued(h),IsTotal(h),RingHomomorphismByImages(r,s,[],[])];
[ true, false, fail ]
gap> STOP_TEST("ring-map-empty-relation.tst");
