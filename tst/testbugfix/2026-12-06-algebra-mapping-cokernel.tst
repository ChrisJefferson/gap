#@local k,o,z,x,y,a,v,h
gap> START_TEST("algebra-mapping-cokernel");
gap> k:=GF(4);; o:=One(k);; z:=Zero(k);;
gap> x:=DiagonalMat([o,z]);; y:=DiagonalMat([z,o]);; a:=AlgebraWithOne(k,[x]);;
gap> v:=DiagonalMat([Z(4),Z(4)^2]);;
gap> h:=AlgebraGeneralMappingByImages(a,a,[x,y],[Zero(a),v]);;
gap> [Dimension(CoKernelOfAdditiveGeneralMapping(h)),Dimension(KernelOfAdditiveGeneralMapping(h))];
[ 2, 2 ]
gap> v*(v^2-v) in ImagesElm(h,Zero(a));
true
gap> STOP_TEST("algebra-mapping-cokernel");
