#@local g, s, h
gap> START_TEST("2026-12-07-group-from-immutable-chain.tst");
gap> g := Group((1,2,3),(2,3));; s := StabChain(g);; h := GroupStabChain(s);;
gap> IsMutable(StabChainMutable(h)) and Set(h) = Set(g);
true
gap> Set(MatrixAutomorphisms([[0,0]]));
[ (), (1,2) ]
gap> STOP_TEST("2026-12-07-group-from-immutable-chain.tst");
