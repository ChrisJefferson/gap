#@local t,a,z,expected
gap> START_TEST("reduction-zero-character.tst");
gap> t := CharacterTable(Group((1,2)));; a := Irr(t)[1];; z := 0*a;;
gap> expected := rec(irreducibles:=[a],remainders:=[]);;
gap> ReducedClassFunctions(t,[z],[a]) = expected;
true
gap> ReducedClassFunctions(t,[z,a]) = expected;
true
gap> ReducedCharacters(t,[z],[a]) = expected;
true
gap> STOP_TEST("reduction-zero-character.tst");
