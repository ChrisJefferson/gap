#@local m,a
gap> START_TEST("one-matrix-row-mutability.tst");
gap> m := [Immutable([2,0]),Immutable([1,1])];;
gap> a := OneSameMutability(m);;
gap> [a, IsMutable(a), List(a,IsMutable)];
[ [ [ 1, 0 ], [ 0, 1 ] ], true, [ false, false ] ]
gap> STOP_TEST("one-matrix-row-mutability.tst");
