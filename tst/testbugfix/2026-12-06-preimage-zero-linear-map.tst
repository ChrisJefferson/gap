#@local v,w,z,maps,m
gap> START_TEST("preimage-zero-linear-map");
gap> v:=GF(2)^2;; w:=GF(2)^1;; z:=Zero(w);;
gap> maps:=[LeftModuleHomomorphismByImages(v,w,BasisVectors(Basis(v)),[z,z]),
>           LeftModuleHomomorphismByMatrix(Basis(v),NullMat(2,1,GF(2)),Basis(w))];;
gap> ForAll(maps,m->PreImagesRepresentative(m,z)=Zero(v) and Size(PreImagesElm(m,z))=4);
true
gap> STOP_TEST("preimage-zero-linear-map");
