#@local orders,g
gap> START_TEST("abelian-fp-input-orders.tst");
gap> orders := [3,2];; g := AbelianGroup(IsFpGroup,orders);; orders[1] := 2;;
gap> [g.1^2 = One(g), g.1^3 = One(g)];
[ false, true ]
gap> STOP_TEST("abelian-fp-input-orders.tst");
