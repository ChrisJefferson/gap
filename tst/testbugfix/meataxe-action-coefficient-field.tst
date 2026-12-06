#@local a,b,c,f
gap> START_TEST("meataxe-action-coefficient-field.tst");
gap> f:=GF(4);; a:=IdentityMat(2,GF(2));; b:=[[One(f),Z(4)]];;
gap> MTX.InducedActionSubMatrixNB(a,b)=IdentityMat(1,f);
true
gap> c:=[b[1],[Zero(f),One(f)]];;
gap> MTX.InducedActionFactorMatrix(a,[],c)=a;
true
gap> STOP_TEST("meataxe-action-coefficient-field.tst");
