#@local g,s,f
gap> START_TEST("pcgs-series-induced-cache.tst");
gap> g:=CyclicGroup(IsPermGroup,5);; PCentralSeries(g,5);;
gap> s:=InducedPcgs(Pcgs(g),g);;
gap> IsInducedPcgs(s) and GroupOfPcgs(s)=g;
true
gap> f:=IsomorphismFpGroup(g);; Order(Image(f,GeneratorsOfGroup(g)[1]));
5
gap> STOP_TEST("pcgs-series-induced-cache.tst");
