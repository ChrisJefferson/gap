#@local m,b
gap> START_TEST("invariant-lattice-matrix-objects.tst");
gap> m := NewMatrix(IsPlistMatrixRep,Rationals,2,[[0,1/2],[2,0]]);;
gap> b := InvariantLattice(Group([m]));;
gap> RankMat(b)=2 and ForAll(Flat(b*Unpack(m)*b^-1),IsInt);
true
gap> STOP_TEST("invariant-lattice-matrix-objects.tst");
