#@local l,v,c
gap> START_TEST("cochain-high-degree");
gap> l:=SimpleLieAlgebra("A",1,Rationals);; v:=AdjointModule(l);;
gap> c:=CochainSpace(v,4);; [Dimension(c),ExtRepOfObj(Zero(c))];
[ 0, [ [  ], [  ], [  ] ] ]
gap> [Dimension(Cocycles(v,4)),Zero(Coboundaries(v,5))=Zero(CochainSpace(v,5))];
[ 0, true ]
gap> STOP_TEST("cochain-high-degree");
