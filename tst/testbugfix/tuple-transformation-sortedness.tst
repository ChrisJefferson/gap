#@local pts
gap> START_TEST("tuple-transformation-sortedness.tst");
gap> pts:=Set([1,2]);;
gap> List([Transformation([2,1]),Transformation([1,1]),IdentityTransformation],
>         t->IsSSortedList(OnTuples(pts,t)));
[ false, false, true ]
gap> STOP_TEST("tuple-transformation-sortedness.tst");
