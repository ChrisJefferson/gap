#@local g,n,p,x
gap> START_TEST("modulo-pcgs-matrix-group.tst");
gap> g := GL(2,4);; n := SL(2,4);; p := ModuloPcgs(g,n);;
gap> RelativeOrders(p);
[ 3 ]
gap> x := GeneratorsOfGroup(n)[1];;
gap> ExponentsOfPcElement(p,x);
[ 0 ]
gap> ExponentsOfPcElement(p,x*p[1]^2);
[ 2 ]
gap> p := ModuloPcgs(g,g);; ExponentsOfPcElement(p,x);
[  ]
gap> PcElementByExponents(p,[]) = One(g);
true
gap> STOP_TEST("modulo-pcgs-matrix-group.tst");
