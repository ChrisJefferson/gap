#@local f,g,m
gap> START_TEST("matrix-action-cache-subfield");
gap> f := GF(4);;
gap> g := Group([], NewIdentityMatrix(IsGenericMatrixRep, f, 1));;
gap> IsNaturalGL(g);
true
gap> NiceMonomorphism(g);;
gap> m := NewMatrix(IsGenericMatrixRep, f, 1, [[Z(4)]]);;
gap> Size(Group([m]));
3
gap> STOP_TEST("matrix-action-cache-subfield");
