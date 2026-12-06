#@local f,m,v
gap> START_TEST("packed-matrix-compatible-vector.tst");
gap> for f in [GF(2),GF(3)] do
>      m:=Matrix(f,[[One(f),One(f)]]); v:=CompatibleVector(m);
>      Print([Length(v),IsZero(v),IsMutable(v),CompatibleVectorFilter(m)(v)],"\n");
>    od;
[ 1, true, true, true ]
[ 1, true, true, true ]
gap> STOP_TEST("packed-matrix-compatible-vector.tst");
