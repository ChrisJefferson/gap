#@local g
gap> START_TEST("omega-trivial-group.tst");
gap> g:=Group(());;
gap> Omega(g,2)=g and Omega(g,3,2)=g;
true
gap> Size(Omega(CyclicGroup(4),2));
2
gap> STOP_TEST("omega-trivial-group.tst");
