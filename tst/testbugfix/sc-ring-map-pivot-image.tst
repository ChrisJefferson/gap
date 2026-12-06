#@local r,s,x,y,h
gap> START_TEST("sc-ring-map-pivot-image.tst");
gap> r:=SmallRing(4,3);; s:=SmallRing(2,2);; x:=One(r);; y:=One(s);;
gap> h:=RingHomomorphismByImages(r,s,[2*x,x],[Zero(s),y]);;
gap> List([0..3],i->Image(h,i*x)=i*y);
[ true, true, true, true ]
gap> STOP_TEST("sc-ring-map-pivot-image.tst");
