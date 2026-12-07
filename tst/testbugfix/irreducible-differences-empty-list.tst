#@local t,a,x
gap> START_TEST("irreducible-differences-empty-list.tst");
gap> t := CharacterTable(Group((1,2)));; a := Irr(t)[1];; x := [a,2*a];;
gap> IrreducibleDifferences(t,x,[]);
[  ]
gap> IrreducibleDifferences(t,x,"triangle") = [a];
true
gap> STOP_TEST("irreducible-differences-empty-list.tst");
