#@local f,a,g,h,z
gap> START_TEST("blow-up-isomorphism-objects");
gap> f:=GF(4);; a:=NewMatrix(IsPlistMatrixRep,f,2,[[1,1],[0,1]]*One(f));;
gap> g:=Group([a]);; h:=BlowUpIsomorphism(g,Basis(f));; z:=Image(h,a);;
gap> [z=BlownUpMat(Basis(f),a),IsPlistMatrixRep(PreImagesRepresentative(h,z)),PreImageElm(h,z)=a];
[ true, true, true ]
gap> STOP_TEST("blow-up-isomorphism-objects");
