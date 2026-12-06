#@local k,a,z
gap> START_TEST("zero-degree-matrix-algebra");
gap> for k in [GF(2),Rationals,Integers mod 4] do
>      a:=FullMatrixAlgebra(k,0);; z:=Zero(a);;
>      Print([One(a)=z, z*z=z, z in a, AsList(a)=[z], Random(a)=z,
>             Dimension(a), DimensionOfVectors(a)],"\n");
>    od;
[ true, true, true, true, true, 0, [ 0, 0 ] ]
[ true, true, true, true, true, 0, [ 0, 0 ] ]
[ true, true, true, true, true, 0, [ 0, 0 ] ]
gap> STOP_TEST("zero-degree-matrix-algebra");
