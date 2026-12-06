#@local r,x,s,d
gap> START_TEST("sc-ring-infinite-pivot.tst");
gap> r:=RingByStructureConstants([0],EmptySCTable(1,0));; x:=r.1;;
gap> s:=Subring(r,[6*x,4*x]);; [x in s,2*x in s,-8*x in s];
[ false, true, true ]
gap> d:=DirectSum(Integers,SmallRing(3,2));;
gap> [Size(d),IsZero(12*d.1),IsZero(3*d.2)];
[ infinity, false, true ]
gap> STOP_TEST("sc-ring-infinite-pivot.tst");
