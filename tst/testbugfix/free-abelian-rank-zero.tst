#@local g
gap> START_TEST("free-abelian-rank-zero.tst");
gap> g := FreeAbelianGroup(0);;
gap> [IsFpGroup(g), Size(g), GeneratorsOfGroup(g)];
[ true, 1, [  ] ]
gap> STOP_TEST("free-abelian-rank-zero.tst");
