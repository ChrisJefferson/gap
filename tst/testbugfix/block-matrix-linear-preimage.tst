#@local f,m,hom
gap> START_TEST("block-matrix-linear-preimage");
gap> f := GF(3);; m := AsBlockMatrix(PermutationMat((1,2),2,f),1,2);;
gap> hom := ActionHomomorphism(Group(m), IdentityMat(2,f), OnRight);;
gap> PreImagesRepresentative(hom, Image(hom,m)) = m;
true
gap> STOP_TEST("block-matrix-linear-preimage");
