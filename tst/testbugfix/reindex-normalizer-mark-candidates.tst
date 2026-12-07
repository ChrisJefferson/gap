#@local t,m,n,k,p,s
gap> START_TEST("reindex-normalizer-mark-candidates.tst");
gap> t:=TableOfMarks(SmallGroup(16,13));;
gap> m:=ConvertToTableOfMarks(rec(SubsTom:=SubsTom(t),MarksTom:=MarksTom(t)));;
gap> n:=NormalizersTom(m);; k:=PositionProperty(n,IsList);;
gap> p:=MappingPermListList([1..Length(n)],Concatenation(List(Set(OrdersTom(m)),i->Reversed(Positions(OrdersTom(m),i)))));;
gap> s:=SortedTom(m,p);; NormalizersTom(s)[k^p]=Set(n[k],x->x^p);
true
gap> STOP_TEST("reindex-normalizer-mark-candidates.tst");
