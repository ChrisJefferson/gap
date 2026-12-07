gap> START_TEST("decomposables-empty-constituents.tst");
gap> ContainedDecomposables([],[2,3],[[1,2],[3,4]],ReturnTrue);
[ [ 2, 3 ] ]
gap> ContainedCharacters(CharacterTable(Group((1,2))),[],[0,0]);
[ [ 0, 0 ] ]
gap> STOP_TEST("decomposables-empty-constituents.tst");
