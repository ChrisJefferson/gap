gap> START_TEST("trivial-modular-nullspace.tst");
gap> List([2,3,4],n->NullspaceModN(IdentityMat(2),n));
[ [ [ 0, 0 ] ], [ [ 0, 0 ] ], [ [ 0, 0 ] ] ]
gap> NullspaceModQ([[2]],6);
[ [ 0 ], [ 3 ] ]
gap> STOP_TEST("trivial-modular-nullspace.tst");
