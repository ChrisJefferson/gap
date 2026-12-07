#@local t,m,known,candidates
gap> START_TEST("refine-normalizer-mark-candidates.tst");
gap> t:=TableOfMarks(SmallGroup(16,13));;
gap> m:=ConvertToTableOfMarks(rec(SubsTom:=SubsTom(t),MarksTom:=MarksTom(t)));;
gap> known:=NormalizersTom(t);; candidates:=NormalizersTom(m);;
gap> ForAll([1..Length(known)],i->candidates[i]=known[i] or
>    (IsList(candidates[i]) and known[i] in candidates[i]));
true
gap> STOP_TEST("refine-normalizer-mark-candidates.tst");
