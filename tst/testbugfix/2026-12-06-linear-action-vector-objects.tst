#@local f,a,g,h
gap> START_TEST("linear-action-vector-objects");
gap> f:=GF(4);; a:=NewIdentityMatrix(IsPlistMatrixRep,f,2);; g:=Group([],a);;
gap> h:=NiceMonomorphism(g);;
gap> PreImagesRepresentative(h,())=a;
true
gap> STOP_TEST("linear-action-vector-objects");
