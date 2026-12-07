#@local a,f,x,y
gap> START_TEST("fp-algebra-basis");
gap> a := FullMatrixAlgebra(GF(3), 2);;
gap> f := IsomorphismFpAlgebra(a);;
gap> x := Basis(a)[2];; y := Basis(a)[3];;
gap> PreImagesRepresentative(f, Image(f,x)*Image(f,y)) = x*y;
true
gap> STOP_TEST("fp-algebra-basis");
