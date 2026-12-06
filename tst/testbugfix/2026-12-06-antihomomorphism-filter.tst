#@local s,h,x
gap> START_TEST("antihomomorphism-filter");
gap> s:=SemigroupByMultiplicationTable([[1,1],[2,2]]);; x:=AsSSortedList(s);;
gap> h:=AntiIsomorphismTransformationSemigroup(s);;
gap> [IsBijective(h),IsMagmaHomomorphism(h),Image(h,x[1]*x[2])=Image(h,x[2])*Image(h,x[1])];
[ true, false, true ]
gap> IsMagmaHomomorphism(AntiIsomorphismTransformationSemigroup(CyclicGroup(2)));
true
gap> STOP_TEST("antihomomorphism-filter");
