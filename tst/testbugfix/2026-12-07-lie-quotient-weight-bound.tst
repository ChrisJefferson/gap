#@local l,a,h,g
gap> START_TEST("lie-quotient-weight-bound");
gap> l:=FreeLieAlgebra(GF(3),2);; a:=l/[Zero(l)];; g:=GeneratorsOfAlgebra(a);;
gap> h:=NilpotentQuotientOfFpLieAlgebra(a,2,[1,2]);;
gap> [Dimension(Range(h)),IsZero(Image(h,g[1]*g[2]))];
[ 2, true ]
gap> h:=NilpotentQuotientOfFpLieAlgebra(a,1,[1,2]);;
gap> [Dimension(Range(h)),IsZero(Image(h,g[2]))];
[ 1, true ]
gap> STOP_TEST("lie-quotient-weight-bound");
