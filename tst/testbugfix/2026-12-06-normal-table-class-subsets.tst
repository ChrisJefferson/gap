#@local t,cl,n
gap> START_TEST("normal-table-class-subsets");
gap> t:=CharacterTable(CyclicGroup(4));; cl:=Positions(OrdersClassRepresentatives(t),2);;
gap> [CharacterTableOfNormalSubgroup(t,[]),CharacterTableOfNormalSubgroup(t,cl)];
[ fail, fail ]
gap> n:=CharacterTableOfNormalSubgroup(t,Concatenation(cl,[1]));; OrdersClassRepresentatives(n);
[ 1, 2 ]
gap> STOP_TEST("normal-table-class-subsets");
