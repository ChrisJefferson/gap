#@local f,s
gap> START_TEST("finite-field-algebra-generators");
gap> f:=GF(4);; s:=Subring(f,[One(f)]);;
gap> [IsLeftIdeal(f,s), IsRightIdeal(f,s), IsTwoSidedIdeal(f,s)];
[ false, false, false ]
gap> AlgebraWithOne(LeftActingDomain(f),GeneratorsOfLeftOperatorRingWithOne(f))=f;
true
gap> STOP_TEST("finite-field-algebra-generators");
