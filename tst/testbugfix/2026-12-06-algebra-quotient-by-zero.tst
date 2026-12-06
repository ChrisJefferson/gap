#@local a,m,f,v
gap> START_TEST("algebra-quotient-by-zero");
gap> a:=FullMatrixAlgebra(GF(2),2);; m:=LeftAlgebraModule(a,\*,GF(2)^2);;
gap> f:=NaturalHomomorphismBySubAlgebraModule(m,SubAlgebraModule(m,[]));;
gap> ForAll(Basis(m),v->PreImagesRepresentative(f,Image(f,v))=v);
true
gap> STOP_TEST("algebra-quotient-by-zero");
