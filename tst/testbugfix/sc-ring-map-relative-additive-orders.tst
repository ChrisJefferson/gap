#@local r,s,t,x,y,h
gap> START_TEST("sc-ring-map-relative-additive-orders.tst");
gap> r:=RingByStructureConstants([2,4],EmptySCTable(2,0));; x:=r.1+r.2;;
gap> s:=Subring(r,[x]);; t:=SmallRing(2,1);; y:=t.1;;
gap> h:=RingGeneralMappingByImages(s,t,[2*x,x],[y,Zero(t)]);;
gap> [IsSingleValued(h),Size(CoKernelOfAdditiveGeneralMapping(h))];
[ false, 2 ]
gap> RingHomomorphismByImages(s,t,[2*x,x],[Zero(t),y])<>fail;
true
gap> STOP_TEST("sc-ring-map-relative-additive-orders.tst");
