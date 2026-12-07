#@local t,m
gap> START_TEST("derived-group-from-abelian-marks.tst");
gap> t:=TableOfMarks(AbelianGroup([8,2]));;
gap> m:=ConvertToTableOfMarks(rec(SubsTom:=SubsTom(t),MarksTom:=MarksTom(t)));;
gap> DerivedSubgroupTom(m,Length(SubsTom(m)));
1
gap> STOP_TEST("derived-group-from-abelian-marks.tst");
