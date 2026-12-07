#@local t, chars, chi
gap> START_TEST("2026-12-07-sorted-repeated-characters.tst");
gap> t := CharacterTable(CyclicGroup(3));; chars := Irr(t);;
gap> chi := First(chars, x -> not ForAll(x, IsRat));;
gap> SortedCharacters(t, [chi, TrivialCharacter(t), chi]) = [TrivialCharacter(t), chi, chi];
true
gap> STOP_TEST("2026-12-07-sorted-repeated-characters.tst");
