#@local t,a,b
gap> START_TEST("irreducible-differences-rectangular.tst");
gap> t := CharacterTable(Group((1,2)));; a := Irr(t)[1];; b := Irr(t)[2];;
gap> IrreducibleDifferences(t,[a,a+b],[b]) = [a];
true
gap> IrreducibleDifferences(t,[b],[a,a+b]) = [a];
true
gap> STOP_TEST("irreducible-differences-rectangular.tst");
