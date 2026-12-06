#@local m,x,s
gap> START_TEST("centralizer-nonassociative-generators.tst");
gap> m:=MagmaByMultiplicationTable([[1,1],[2,1]]);; x:=MagmaElement(m,2);;
gap> s:=Submagma(m,[x]);;
gap> [IsCentral(s,x), IsCentral(s,s), IsCentral(s,MagmaElement(m,1))];
[ false, false, false ]
gap> STOP_TEST("centralizer-nonassociative-generators.tst");
