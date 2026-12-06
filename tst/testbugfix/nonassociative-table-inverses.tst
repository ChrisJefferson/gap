#@local m
gap> START_TEST("nonassociative-table-inverses.tst");
gap> m:=MagmaWithInversesByMultiplicationTable([[1,2,3],[2,1,2],[3,1,1]]);;
gap> List(AsSSortedList(m),x->x*Inverse(x)=One(m) and Inverse(x)*x=One(m));
[ true, true, true ]
gap> STOP_TEST("nonassociative-table-inverses.tst");
