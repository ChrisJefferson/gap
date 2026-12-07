#@local f,a,h
gap> START_TEST("fp-algebra-generators");
gap> f := GF(3);;
gap> for a in [FullMatrixAlgebra(f,1), AlgebraWithOne(f,[NullMat(2,2,f)])] do
>      h := IsomorphismFpAlgebra(a);
>      Print(PreImagesRepresentative(h, One(Range(h))) = One(a), "\n");
>    od;
true
true
gap> STOP_TEST("fp-algebra-generators");
