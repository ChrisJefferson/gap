gap> START_TEST("equivalence-classes-meeting-subset");
gap> r := EquivalenceRelationByPartition(Domain([1..3]), [[1,2]]);;
gap> Set(EquivalenceClasses(r,[2,3]), AsSSortedList);
[ [ 1, 2 ], [ 3 ] ]
gap> STOP_TEST("equivalence-classes-meeting-subset");
