#@local m,g,h
gap> START_TEST("finite-rational-matrix-objects.tst");
gap> m := NewMatrix(IsPlistMatrixRep,Rationals,2,[[0,1/2],[2,0]]);;
gap> g := Group([m]);; IsFinite(g);
true
gap> h := NiceMonomorphism(g);;
gap> [Order(Image(h,m)), PreImagesRepresentative(h,Image(h,m))=m];
[ 2, true ]
gap> m := NewMatrix(IsPlistMatrixRep,Rationals,2,[[1,1/2],[0,1]]);;
gap> IsFinite(Group([m]));
false
gap> STOP_TEST("finite-rational-matrix-objects.tst");
