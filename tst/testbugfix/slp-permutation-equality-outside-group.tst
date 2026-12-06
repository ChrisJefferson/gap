#@local p,q,a,b
gap> START_TEST("slp-permutation-equality-outside-group.tst");
gap> p:=(1,2)(3,4)(5,6);; q:=(1,2)(5,6);;
gap> a:=StraightLineProgGens([p],[1])[1];; b:=StraightLineProgGens([q],[1])[1];;
gap> [a=b,a=q,q=a,a=p,p=a];
[ false, false, false, true, true ]
gap> STOP_TEST("slp-permutation-equality-outside-group.tst");
