#@local g,h
gap> START_TEST("smallest-generators-pc-words.tst");
gap> g:=AbelianGroup([2,2,2]);;
gap> GeneratorsSmallest(g)=AsList(FamilyPcgs(g));
true
gap> h:=Subgroup(g,[g.1*g.2,g.2*g.3]);;
gap> GeneratorsSmallest(h)=Filtered(AsSSortedList(h),x->not IsOne(x)){[1,2]};
true
gap> h:=Subgroup(g,[g.3,g.1]);; GeneratorsSmallest(h)=[g.1,g.3];
true
gap> STOP_TEST("smallest-generators-pc-words.tst");
