gap> START_TEST("zero-degree-binary-relation");
gap> List([BinaryRelationOnPoints([]), AsBinaryRelationOnPoints(())],
>         r -> [DegreeOfBinaryRelation(r), Size(Source(r)), Successors(r)]);
[ [ 0, 0, [  ] ], [ 0, 0, [  ] ] ]
gap> STOP_TEST("zero-degree-binary-relation");
