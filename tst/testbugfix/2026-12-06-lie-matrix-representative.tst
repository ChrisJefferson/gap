#@local r,l
gap> START_TEST("lie-matrix-representative");
gap> for r in [Integers,GF(3)] do
>      l:=FullMatrixLieAlgebra(r,2);;
>      Print([Representative(l) in l, Zero(l) in l],"\n");
>    od;
[ true, true ]
[ true, true ]
gap> STOP_TEST("lie-matrix-representative");
