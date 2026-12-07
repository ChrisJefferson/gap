#@local t,chars
gap> START_TEST("contained-characters-modular-degree.tst");
gap> t := CharacterTable(Group((1,2)));; chars := [3*TrivialCharacter(t)];;
gap> ContainedCharacters(t,chars,[1,1]);
[ [ 1, 1 ] ]
gap> ContainedCharacters(t,chars,[[1,2],1]);
[ [ 1, 1 ] ]
gap> STOP_TEST("contained-characters-modular-degree.tst");
