#@local g,n,p
gap> START_TEST("modulo-pcgs-relative-order.tst");
gap> g := CyclicGroup(6);; n := SylowSubgroup(g,3);; p := ModuloPcgs(g,n);;
gap> List([One(g), GeneratorsOfGroup(n)[1], GeneratorsOfGroup(SylowSubgroup(g,2))[1]],
>         x -> RelativeOrderOfPcElement(p,x));
[ 1, 1, 2 ]
gap> STOP_TEST("modulo-pcgs-relative-order.tst");
