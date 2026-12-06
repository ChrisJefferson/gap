#@local w,x
gap> START_TEST("matrix-wreath-decomposition");
gap> w := WreathProduct(SL(2,3), Group((1,2)));;
gap> x := IdentityMat(4,GF(3));; x[2,2] := Zero(GF(3));;
gap> ListWreathProductElement(w,x);
fail
gap> ListWreathProductElement(w,IdentityMat(5,GF(3)));
fail
gap> x := IdentityMat(4,GF(9));; x[1,1] := Z(9);;
gap> ListWreathProductElement(w,x);
fail
gap> x[1,1] := Z(3);; WreathProductElementListNC(w,ListWreathProductElement(w,x)) = x;
true
gap> STOP_TEST("matrix-wreath-decomposition");
