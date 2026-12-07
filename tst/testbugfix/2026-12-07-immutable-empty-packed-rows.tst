#@local m,n
gap> START_TEST("immutable-empty-packed-rows");
gap> m:=NewZeroMatrix(IsGF2MatrixRep,GF(2),2,0);; n:=ImmutableMatrix(GF(512),m);;
gap> [IsMatrix(n),IsMutable(n),n=m,DimensionsMat(n)];
[ true, false, true, [ 2, 0 ] ]
gap> STOP_TEST("immutable-empty-packed-rows");
