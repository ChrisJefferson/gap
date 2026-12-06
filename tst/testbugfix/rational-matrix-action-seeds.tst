#@local m,g,iso
gap> START_TEST("rational-matrix-action-seeds.tst");
gap> m := NewMatrix(IsPlistMatrixRep,Rationals,2,[[0,1],[1,0]]);;
gap> g := Group([m]);; iso := IsomorphismPermGroup(g);;
gap> [Order(Image(iso,m)), PreImagesRepresentative(iso,Image(iso,m))=m];
[ 2, true ]
gap> GrowthFunctionOfGroup(Group([One(m)]),3);
[ 1 ]
gap> STOP_TEST("rational-matrix-action-seeds.tst");
