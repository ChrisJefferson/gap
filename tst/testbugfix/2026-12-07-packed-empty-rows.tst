#@local pair,f,m
gap> START_TEST("packed-empty-rows");
gap> for pair in [[IsGF2MatrixRep,GF(2)],[Is8BitMatrixRep,GF(4)]] do
>   f := pair[2];; m := NewMatrix(pair[1],f,0,[[],[]]);;
>   Print([NrRows(m),NrCols(m),BaseDomain(m)=f,pair[1](m)],"\n");
> od;
[ 2, 0, true, true ]
[ 2, 0, true, true ]
gap> STOP_TEST("packed-empty-rows");
