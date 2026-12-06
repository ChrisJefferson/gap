#@local b,a,t
gap> START_TEST("partial-perm-conjugation-actions.tst");
gap> a:=PartialPerm([2,4,7],[4,2,7]);; b:=PartialPerm([2,4,7],[4,7,2]);;
gap> t:=[a,b,a];;
gap> OnTuples(t,b)=List(t,x->b^-1*x*b);
true
gap> OnSets(Set(t),b)=Set(t,x->b^-1*x*b);
true
gap> OnTuples([2,3,4],b);
[ 4, 7 ]
gap> STOP_TEST("partial-perm-conjugation-actions.tst");
