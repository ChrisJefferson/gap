#@local r,s,x,y
gap> START_TEST("sc-ring-mixed-additive-span.tst");
gap> r:=RingByStructureConstants([2,3],EmptySCTable(2,0));;
gap> s:=Subring(r,[r.1+r.2]);; [Size(s),Characteristic(s),r.1 in s,r.2 in s];
[ 6, 6, true, true ]
gap> r:=RingByStructureConstants([2,4],EmptySCTable(2,0));; x:=r.1+r.2;; y:=2*r.2;;
gap> s:=Subring(r,[x,y]);; [Size(s),Characteristic(s),r.1 in s,y in s];
[ 4, 4, false, true ]
gap> STOP_TEST("sc-ring-mixed-additive-span.tst");
