#@local v,rows,b
gap> START_TEST("oversized-semi-echelon-basis.tst");
gap> for rows in [[[1,0],[0,1]], [[[1,0]],[[0,1]]]] do
>      v := VectorSpace(Rationals,rows{[1]});
>      Print([Basis(v,rows)=fail,SemiEchelonBasis(v,rows)=fail,
>             SemiEchelonBasis(v,rows{[1]})<>fail],"\n");
>    od;
[ true, true, true ]
[ true, true, true ]
gap> STOP_TEST("oversized-semi-echelon-basis.tst");
