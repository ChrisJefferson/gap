#@local g,d
gap> START_TEST("external-subset-order");
gap> g:=Group((1,2));; d:=[3,1,2];;
gap> List([[],[1],[3]],s->Set(Enumerator(ExternalSubset(g,d,s,OnPoints))));
[ [  ], [ 1, 2 ], [ 3 ] ]
gap> STOP_TEST("external-subset-order");
