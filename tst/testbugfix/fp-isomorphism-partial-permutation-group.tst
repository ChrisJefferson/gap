#@local g,f
gap> START_TEST("fp-isomorphism-partial-permutation-group.tst");
gap> g:=Group(List([(1,2,3),(1,2)],p->AsPartialPerm(p,[1,2,3,5])));;
gap> f:=IsomorphismFpGroup(g);;
gap> IsFpGroup(Image(f)) and Size(Image(f))=6 and
>    ForAll(g,x->PreImagesRepresentative(f,Image(f,x))=x);
true
gap> IsCentralFactor(g);
true
gap> STOP_TEST("fp-isomorphism-partial-permutation-group.tst");
