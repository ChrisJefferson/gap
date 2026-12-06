#@local r,x,s,h
gap> START_TEST("sc-ring-map-nonleading-pivot.tst");
gap> r:=RingByStructureConstants([2,4],EmptySCTable(2,0));;
gap> x:=r.1+r.2;; s:=Subring(r,[x]);;
gap> h:=RingHomomorphismByImages(s,s,[x],[-x]);;
gap> ForAll([0..3],i->Image(h,i*x)=-i*x);
true
gap> STOP_TEST("sc-ring-map-nonleading-pivot.tst");
