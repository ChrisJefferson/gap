#@local g, hom
gap> START_TEST("natural-character-permutation-image.tst");
gap> g := Group((1,2));;
gap> hom := GroupHomomorphismByImages(g, SymmetricGroup(4), [(1,2)], [(3,4)]);;
gap> ValuesOfClassFunction(NaturalCharacter(hom));
[ 2, 0 ]
gap> hom := GroupHomomorphismByImages(g, SymmetricGroup(4), [(1,2)], [()]);;
gap> ValuesOfClassFunction(NaturalCharacter(hom));
[ 0, 0 ]
gap> STOP_TEST("natural-character-permutation-image.tst");
