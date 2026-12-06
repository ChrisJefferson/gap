gap> START_TEST("position-sublist-holes.tst");
gap> List([0,2,4],i->PositionSublist([1,,2,,2],[,2],i));
[ 2, 4, fail ]
gap> PositionSublist([1,,1,2],[1,2]);
3
gap> STOP_TEST("position-sublist-holes.tst");
