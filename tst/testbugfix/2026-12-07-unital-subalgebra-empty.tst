#@local f,a,s
gap> START_TEST("2026-12-07-unital-subalgebra-empty.tst");
gap> f:=GF(3);; a:=FullMatrixAlgebra(f,2);; s:=SubalgebraWithOne(a,[]);;
gap> IsIdenticalObj(Parent(s),a) and Set(s)=Set(f,x->x*One(a));
true
gap> STOP_TEST("2026-12-07-unital-subalgebra-empty.tst");
