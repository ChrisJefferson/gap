#@local a,b,c
gap> START_TEST("transfer-diagram-shared-map");
gap> a:=[[1..3],2,2];; b:=[2,[2,3],1];; c:=[[2,3],3,1];;
gap> TransferDiagram(a,b,c);
fail
gap> c[3];
1
gap> a:=[[1..3],2,2];; b:=[2,[2,3],1];; c:=[[2,3],3,1];;
gap> CommutativeDiagram(a,b,b,c);
fail
gap> STOP_TEST("transfer-diagram-shared-map");
