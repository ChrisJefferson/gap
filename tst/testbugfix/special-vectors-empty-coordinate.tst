#@local t
gap> START_TEST("special-vectors-empty-coordinate.tst");
gap> t := CharacterTable(Group((1,2)));;
gap> ContainedSpecialVectors(t,[],[1,[]],ReturnTrue);
[  ]
gap> ContainedPossibleCharacters(t,[],[1,[-1,1]]);
[ [ 1, -1 ], [ 1, 1 ] ]
gap> STOP_TEST("special-vectors-empty-coordinate.tst");
