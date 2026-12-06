gap> START_TEST("matching-sublist-empty.tst");
gap> [IsMatchingSublist([], [1]), IsMatchingSublist([], []), IsMatchingSublist([1], [], 2)];
[ false, true, true ]
gap> STOP_TEST("matching-sublist-empty.tst");
