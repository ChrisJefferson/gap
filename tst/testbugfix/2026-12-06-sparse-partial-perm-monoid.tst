#@local s,h,elts
gap> START_TEST("sparse-partial-perm-monoid");
gap> s:=Semigroup(EmptyPartialPerm(),PartialPerm([2],[2]));;
gap> h:=IsomorphismTransformationMonoid(s);; elts:=AsSSortedList(s);;
gap> [Size(Range(h)),Image(h,One(s))=IdentityTransformation,List(elts,x->PreImageElm(h,Image(h,x)))=elts];
[ 2, true, true ]
gap> STOP_TEST("sparse-partial-perm-monoid");
