#@local g,t,h,n
gap> START_TEST("unsplit-normal-subgroup-characters");
gap> g:=SmallGroup(32,49);; t:=CharacterTable(g);;
gap> h:=First(NormalSubgroups(g),h->Size(h)=8 and not IsAbelian(h));;
gap> n:=CharacterTableOfNormalSubgroup(t,ClassPositionsOfNormalSubgroup(t,h));;
gap> [Size(n),SortedList(List(Irr(n),DegreeOfCharacter))];
[ 8, [ 1, 1, 1, 1, 2 ] ]
gap> STOP_TEST("unsplit-normal-subgroup-characters");
