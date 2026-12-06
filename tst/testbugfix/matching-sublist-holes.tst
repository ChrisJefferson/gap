gap> START_TEST("matching-sublist-holes.tst");
gap> List([[,2],[1,2],[,3]],s->IsMatchingSublist([1,,2],s,2));
[ true, false, false ]
gap> STOP_TEST("matching-sublist-holes.tst");
