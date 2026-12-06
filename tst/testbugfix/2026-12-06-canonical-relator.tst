gap> START_TEST("canonical-relator");
gap> List([[], [1,2,1], [-2,-2], [1,-2,1,-2]], CanonicalRelator);
[ [  ], [ 2, 1, 1 ], [ 2, 2 ], [ 2, -1, 2, -1 ] ]
gap> STOP_TEST("canonical-relator");
