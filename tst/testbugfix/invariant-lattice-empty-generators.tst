#@local g
gap> START_TEST("invariant-lattice-empty-generators.tst");
gap> g := Group([],IdentityMat(3));;
gap> InvariantLattice(g);
[ [ 1, 0, 0 ], [ 0, 1, 0 ], [ 0, 0, 1 ] ]
gap> STOP_TEST("invariant-lattice-empty-generators.tst");
