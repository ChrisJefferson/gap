gap> START_TEST("random-partial-perm-empty-support");
gap> List([[[]], [[],[5]], [[3],[]]], a->CallFuncList(RandomPartialPerm,a)=PartialPerm([],[]));
[ true, true, true ]
gap> STOP_TEST("random-partial-perm-empty-support");
