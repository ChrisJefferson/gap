#@local b,f
gap> START_TEST("empty-basis-coordinates");
gap> f:=GF(2);; b:=Basis(TrivialSubmodule(f^1));;
gap> List([Zero(f^1),Zero(f^2),[One(f)]],v->Coefficients(b,v));
[ [  ], fail, fail ]
gap> STOP_TEST("empty-basis-coordinates");
