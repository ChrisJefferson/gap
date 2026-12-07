#@local g, chi, rep
gap> START_TEST("2026-12-07-trivial-dixon-representation.tst");
gap> g := Group(());; chi := TrivialCharacter(g);;
gap> rep := IrreducibleRepresentationsDixon(g, chi);;
gap> IsGroupHomomorphism(rep) and Image(rep, One(g)) = [[1]];
true
gap> Length(IrreducibleRepresentationsDixon(g, [chi]));
1
gap> STOP_TEST("2026-12-07-trivial-dixon-representation.tst");
