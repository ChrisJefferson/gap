gap> START_TEST("binary-relation-fixed-tail");
gap> r := BinaryRelationOnPoints([[1,3],[],[2]]);; t := Transformation([2,2]);;
gap> [r*() = r, ()*r = r, Successors(r*t), Successors(t*r)];
[ true, true, [ [ 2, 3 ], [  ], [ 2 ] ], [ [  ], [  ], [ 2 ] ] ]
gap> STOP_TEST("binary-relation-fixed-tail");
