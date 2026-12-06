#@local d,v
gap> START_TEST("empty-matrix-module-coefficients");
gap> for d in [[0,0],[0,3],[3,0]] do
>      v:=FullMatrixModule(GF(3),d[1],d[2]);
>      Print(Coefficients(Basis(v),Zero(v)),"\n");
>    od;
[  ]
[  ]
[  ]
gap> STOP_TEST("empty-matrix-module-coefficients");
