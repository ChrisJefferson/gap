#@local a,b,c,r
gap> START_TEST("transfer-diagram-fixed-points");
gap> a:=[1,2];; b:=[[1,2],[1,2]];; c:=[[1,2],1];;
gap> r:=TransferDiagram(a,b,c);; [r.impbetween,r.impinside2,b,c];
[ [ 1, 2 ], [ 1 ], [ 1, 1 ], [ 1, 1 ] ]
gap> STOP_TEST("transfer-diagram-fixed-points");
