#@local v,gens,b
gap> START_TEST("validate-basis-without-computing-another.tst");
gap> for gens in [[[1,0],[0,1]],[[[1,0]],[[0,1]]]] do
>      v := VectorSpace(Rationals,gens); b := Basis(v,gens);
>      Print([BasisVectors(b)=gens,HasDimension(v)],"\n");
>    od;
[ true, false ]
[ true, false ]
gap> STOP_TEST("validate-basis-without-computing-another.tst");
