#@local r,s,d,x,y
gap> START_TEST("sc-ring-direct-sum-cyclic-subring.tst");
gap> r:=RingByStructureConstants([2,4],EmptySCTable(2,0));; x:=r.1+r.2;;
gap> s:=Subring(r,[x]);; d:=DirectSum(s,s);; y:=Image(Embedding(d,2),x);;
gap> [Size(d),IsZero(2*y),IsZero(4*y),Image(Projection(d,2),y)=x];
[ 16, false, true, true ]
gap> STOP_TEST("sc-ring-direct-sum-cyclic-subring.tst");
