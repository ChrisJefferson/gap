#@local t,m
gap> START_TEST("normalizers-from-marks.tst");
gap> t:=TableOfMarks(SymmetricGroup(3));;
gap> m:=ConvertToTableOfMarks(rec(SubsTom:=SubsTom(t),MarksTom:=MarksTom(t)));;
gap> NormalizersTom(m)=List([1..4],i->NormalizerTom(t,i));
true
gap> STOP_TEST("normalizers-from-marks.tst");
