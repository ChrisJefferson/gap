#@local g
gap> START_TEST("earns-nonfaithful-orbit.tst");
gap> g:=Group((1,2),(3,4));;
gap> Set(Earns(g,[3,4]),h->Difference(AsSet(h),[()]));
[ [ (3,4) ], [ (1,2)(3,4) ] ]
gap> STOP_TEST("earns-nonfaithful-orbit.tst");
