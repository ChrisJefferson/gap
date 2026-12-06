#@local g,h
gap> START_TEST("sparse-action-point-stabilizer");
gap> g:=SymmetricGroup(3);; h:=SparseActionHomomorphism(g,[1..3],[1],OnPoints);;
gap> [Image(h,(2,3)), Size(Kernel(h))];
[ (2,3), 1 ]
gap> STOP_TEST("sparse-action-point-stabilizer");
