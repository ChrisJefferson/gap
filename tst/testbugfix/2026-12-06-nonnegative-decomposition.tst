gap> START_TEST("nonnegative-decomposition");
gap> Decomposition([[3]],[[0],[-3],[1]],"nonnegative");
[ [ 0 ], fail, fail ]
gap> Decomposition([[3]],[[0],[9],[E(3)]],"nonnegative");
[ [ 0 ], [ 3 ], fail ]
gap> STOP_TEST("nonnegative-decomposition");
