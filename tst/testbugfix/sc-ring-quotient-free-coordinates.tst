#@local t,r,i,h,y
gap> START_TEST("sc-ring-quotient-free-coordinates.tst");
gap> t:=EmptySCTable(2,0);; SetEntrySCTable(t,1,1,[1,1]);;
gap> r:=RingByStructureConstants([0,4],t);; i:=Subring(r,[2*r.2]);;
gap> h:=NaturalHomomorphismByIdeal(r,i);; y:=Image(h,r.1);;
gap> [Size(Range(h)),IsZero(6*y),y*y=y,IsZero(Image(h,r.2)),IsZero(Image(h,2*r.2))];
[ infinity, false, true, false, true ]
gap> STOP_TEST("sc-ring-quotient-free-coordinates.tst");
