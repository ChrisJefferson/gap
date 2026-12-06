#@local r
gap> START_TEST("sc-ring-trivial-coordinate.tst");
gap> r:=SmallRing(1,1);; GeneratorsOfRing(r)=[Zero(r)];
true
gap> List(Subrings(r),Size);
[ 1 ]
gap> r:=RingByStructureConstants([2,1],EmptySCTable(2,0));;
gap> List(GeneratorsOfRing(r),ExtRepOfObj);
[ [ 1, 0 ], [ 0, 0 ] ]
gap> STOP_TEST("sc-ring-trivial-coordinate.tst");
