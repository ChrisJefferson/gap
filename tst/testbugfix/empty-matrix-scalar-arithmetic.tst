#@local f,d,m,s
gap> START_TEST("empty-matrix-scalar-arithmetic.tst");
gap> f:=GF(3);; s:=Z(3);;
gap> for d in [[0,0],[0,3],[3,0]] do
>      m:=NewZeroMatrix(IsPlistMatrixRep,f,d[1],d[2]);
>      Assert(0,ForAll([s*m,m*s,m/s],x->DimensionsMat(x)=d and BaseDomain(x)=f));
>    od;
gap> STOP_TEST("empty-matrix-scalar-arithmetic.tst");
