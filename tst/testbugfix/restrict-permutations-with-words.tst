#@local p,w,s,r
gap> START_TEST("restrict-permutations-with-words.tst");
gap> p:=(1,2)(3,4);; w:=GeneratorsWithMemory([p])[1];;
gap> s:=StraightLineProgGens([p],[1])[1];;
gap> r:=RestrictedPermNC(w,[3,4]);;
gap> [r=(3,4), ResultOfStraightLineProgram(SLPOfElm(r),[(3,4)])=r];
[ true, true ]
gap> List([[],[1,2],[3,4],[1..4]],d->RestrictedPerm(s,d)=RestrictedPermNC(s,d));
[ true, true, true, true ]
gap> STOP_TEST("restrict-permutations-with-words.tst");
