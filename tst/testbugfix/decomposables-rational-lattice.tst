gap> START_TEST("decomposables-rational-lattice.tst");
gap> ContainedDecomposables([[1/2]],[2],[1/2],ReturnTrue);
[ [ 1/2 ] ]
gap> ContainedDecomposables([[1/2]],[2],[[1/4,1/2,3/2]],x->x[1]<1);
[ [ 1/2 ] ]
gap> STOP_TEST("decomposables-rational-lattice.tst");
