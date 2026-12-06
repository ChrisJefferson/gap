#@local f,a,g
gap> START_TEST("matrix-object-canonical-action-base.tst");
gap> f:=GF(3);; a:=NewMatrix(IsPlistMatrixRep,f,1,[[-One(f)]]);; g:=Group([a]);;
gap> BaseOfGroup(UnderlyingExternalSet(CanonicalNiceMonomorphism(g)))=RowsOfMatrix(One(g));
true
gap> LargestElementGroup(g)=Maximum(AsList(g));
true
gap> STOP_TEST("matrix-object-canonical-action-base.tst");
