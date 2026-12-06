#@local g,n,x
gap> START_TEST("matrix-centralizer-modulo");
gap> g:=GL(2,2);; n:=DerivedSubgroup(g);; x:=First(g,y->Order(y)=2);;
gap> List([TrivialSubgroup(g),n],h->Size(CentralizerModulo(g,h,x)));
[ 2, 6 ]
gap> STOP_TEST("matrix-centralizer-modulo");
