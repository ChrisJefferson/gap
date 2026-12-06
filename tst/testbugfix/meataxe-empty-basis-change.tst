#@local b,n
gap> START_TEST("meataxe-empty-basis-change.tst");
gap> MTX.NormedBasisAndBaseChange([]);
[ [  ], [  ] ]
gap> b:=[[0,2,1]]*One(GF(3));; n:=MTX.NormedBasisAndBaseChange(b);;
gap> n[2]*b=n[1];
true
gap> STOP_TEST("meataxe-empty-basis-change.tst");
