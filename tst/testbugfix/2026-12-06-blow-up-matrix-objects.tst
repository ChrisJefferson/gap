#@local f,b,m,v
gap> START_TEST("blow-up-matrix-objects");
gap> f:=GF(4);; b:=Basis(f);; m:=NewMatrix(IsPlistMatrixRep,f,1,[[Z(4)]]);;
gap> v:=NewVector(IsPlistVectorRep,f,[Z(4)]);;
gap> BlownUpMat(b,m)=BlownUpMat(b,[[Z(4)]]);
true
gap> BlownUpVector(b,v)*BlownUpMat(b,m)=Coefficients(b,Z(4)^2);
true
gap> STOP_TEST("blow-up-matrix-objects");
