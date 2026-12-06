#@local d,m
gap> START_TEST("empty-matrix-module");
gap> for d in [[0,2],[2,0]] do
>      m:=FullMatrixModule(GF(3),d[1],d[2]);;
>      Print([Zero(m) in m,AsList(m)=[Zero(m)],Size(m),DimensionOfVectors(m)],"\n");
>    od;
[ true, true, 1, [ 0, 2 ] ]
[ true, true, 1, [ 2, 0 ] ]
gap> STOP_TEST("empty-matrix-module");
