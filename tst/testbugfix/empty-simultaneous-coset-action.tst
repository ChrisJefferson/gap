#@local g,h
gap> START_TEST("empty-simultaneous-coset-action");
gap> g:=SymmetricGroup(3);; h:=FactorCosetAction(g,[]);;
gap> [Source(h)=g, Size(Range(h)), Kernel(h)=g, Image(h,(1,2,3))];
[ true, 1, true, () ]
gap> STOP_TEST("empty-simultaneous-coset-action");
