#@local g,id,p
gap> START_TEST("linear-action-preimage-domain.tst");
gap> id := NewIdentityMatrix(IsPlistMatrixRep,Rationals,2);;
gap> g := Group([],id);; p := AsSSortedList(g)[1];;
gap> [BaseDomain(p)=Rationals, p*id=id];
[ true, true ]
gap> STOP_TEST("linear-action-preimage-domain.tst");
