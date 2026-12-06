#@local q,a,b,qr
gap> START_TEST("packed-low-degree-quotrem");
gap> for q in [2,3,4] do
>      a:=[One(GF(q))]; b:=ListWithIdenticalEntries(4,One(GF(q)));
>      ConvertToVectorRep(a,q); ConvertToVectorRep(b,q);
>      qr:=QuotRemCoeffs(a,1,b,4); Print([Length(qr[1]),qr[2]=a],"\n");
>    od;
[ 0, true ]
[ 0, true ]
[ 0, true ]
gap> STOP_TEST("packed-low-degree-quotrem");
