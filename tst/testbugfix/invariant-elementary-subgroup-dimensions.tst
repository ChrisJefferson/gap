#@local g,t
gap> START_TEST("invariant-elementary-subgroup-dimensions.tst");
gap> g := ElementaryAbelianGroup(4);; t := TrivialSubgroup(g);;
gap> List(InvariantSubgroupsElementaryAbelianGroup(g,[IdentityMapping(g)],[1]),Size);
[ 2, 2, 2 ]
gap> [InvariantSubgroupsElementaryAbelianGroup(t,[],[1]),InvariantSubgroupsElementaryAbelianGroup(t,[],0)=[t]];
[ [  ], true ]
gap> STOP_TEST("invariant-elementary-subgroup-dimensions.tst");
