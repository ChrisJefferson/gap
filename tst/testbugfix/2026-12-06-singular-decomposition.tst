#@local a
gap> START_TEST("singular-decomposition");
gap> for a in [[[0]], [[1,2,3],[2,4,6]]] do
>      Print(Decomposition(a,a,0)," ",DecompositionInt(a,a,0),"\n");
>    od;
[ fail ] [ fail ]
[ fail, fail ] [ fail, fail ]
gap> DecompositionInt([[83]],[[83]],0);
[ [ 1 ] ]
gap> STOP_TEST("singular-decomposition");
