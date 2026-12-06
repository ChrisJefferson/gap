#@local g,h,a,b
gap> START_TEST("trivial-presentation-coset-table-images.tst");
gap> g:=Range(IsomorphismFpGroup(AlternatingGroup(4)));;
gap> h:=Subgroup(g,[g.1^Order(g.1)]);; a:=IsomorphismFpGroup(h);;
gap> b:=a*EpimorphismNilpotentQuotient(Image(a));;
gap> Image(b,One(h))=One(Range(b));
true
gap> STOP_TEST("trivial-presentation-coset-table-images.tst");
