#@local t,w
gap> START_TEST("wreath-character-table-degree-zero.tst");
gap> t := CharacterTable(CyclicGroup(2));; w := CharacterTableWreathSymmetric(t,0);;
gap> [Size(w), List(Irr(w),ValuesOfClassFunction), ClassParameters(w)];
[ 1, [ [ 1 ] ], [ [ [  ], [  ] ] ] ]
gap> STOP_TEST("wreath-character-table-degree-zero.tst");
