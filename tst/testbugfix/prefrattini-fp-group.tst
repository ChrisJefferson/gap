#@local f,g,p
gap> START_TEST("prefrattini-fp-group.tst");
gap> f:=FreeGroup(1);; g:=f/[f.1^4];; p:=PrefrattiniSubgroup(g);;
gap> [Size(p), g.1^2 in p, g.1 in p];
[ 2, true, false ]
gap> STOP_TEST("prefrattini-fp-group.tst");
