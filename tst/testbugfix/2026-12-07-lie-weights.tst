#@local l,g,a,weights
gap> START_TEST("lie-weights");
gap> l:=FreeLieAlgebra(Rationals,2);; g:=GeneratorsOfAlgebra(l);;
gap> a:=l/[g[2]];; weights:=Immutable([1,2]);;
gap> Dimension(Range(NilpotentQuotientOfFpLieAlgebra(a,3,weights)));
1
gap> STOP_TEST("lie-weights");
