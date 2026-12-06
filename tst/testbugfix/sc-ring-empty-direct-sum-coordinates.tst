#@local r,d,z
gap> START_TEST("sc-ring-empty-direct-sum-coordinates.tst");
gap> r:=RingByStructureConstants([],EmptySCTable(0,0));; z:=Zero(r);;
gap> [Size(r),One(r)=z,z*z=z];
[ 1, true, true ]
gap> d:=DirectSum(r,r);;
gap> List([1,2],i->Image(Projection(d,i),Image(Embedding(d,i),z))=z);
[ true, true ]
gap> STOP_TEST("sc-ring-empty-direct-sum-coordinates.tst");
