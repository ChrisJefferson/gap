#@local t, s
gap> START_TEST("2026-12-07-sorted-table-class-permutation.tst");
gap> t := CharacterTable(SymmetricGroup(3));; s := SortedCharacterTable(t, [1]);;
gap> [ClassPermutation(s), SizesConjugacyClasses(s) = SizesConjugacyClasses(t)];
[ (), true ]
gap> STOP_TEST("2026-12-07-sorted-table-class-permutation.tst");
