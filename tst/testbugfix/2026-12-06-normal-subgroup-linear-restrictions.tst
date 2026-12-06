#@local t,n
gap> START_TEST("normal-subgroup-linear-restrictions");
gap> t:=CharacterTable(QuaternionGroup(8));; n:=CharacterTableOfNormalSubgroup(t,ClassPositionsOfCentre(t));;
gap> [Size(n),Set(Irr(n),ValuesOfClassFunction)];
[ 2, [ [ 1, -1 ], [ 1, 1 ] ] ]
gap> STOP_TEST("normal-subgroup-linear-restrictions");
