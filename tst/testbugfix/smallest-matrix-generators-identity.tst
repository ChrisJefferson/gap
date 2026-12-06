#@local a,g
gap> START_TEST("smallest-matrix-generators-identity.tst");
gap> a:=ImmutableMatrix(GF(3),[[-Z(3)^0]]);; g:=Group([a]);;
gap> GeneratorsSmallest(g)=[a];
true
gap> GeneratorsSmallest(Group([],One(a)));
[  ]
gap> STOP_TEST("smallest-matrix-generators-identity.tst");
