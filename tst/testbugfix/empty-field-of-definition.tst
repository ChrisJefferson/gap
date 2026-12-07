gap> START_TEST("empty-field-of-definition.tst");
gap> List([2,3,5], p -> SizeOfFieldOfDefinition([],p));
[ 2, 3, 5 ]
gap> SizeOfFieldOfDefinition([E(3)],2);
4
gap> STOP_TEST("empty-field-of-definition.tst");
