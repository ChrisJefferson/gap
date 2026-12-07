#@local s,t
gap> START_TEST("relative-permutation-character");
gap> s := CharacterTable(AlternatingGroup(3));; t := CharacterTable(SymmetricGroup(3));;
gap> StoreFusion(s,FusionConjugacyClasses(s,t),t);;
gap> PermCharInfoRelative(s,t,TrivialCharacter(t)).display.classes;
[ 1, 2, 3 ]
gap> STOP_TEST("relative-permutation-character");
