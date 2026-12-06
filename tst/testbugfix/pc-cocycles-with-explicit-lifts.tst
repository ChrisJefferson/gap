#@local g,m,r
gap> START_TEST("pc-cocycles-with-explicit-lifts.tst");
gap> g := ElementaryAbelianGroup(4);; m := Group(g.2);;
gap> r := OneCocycles([g.1],m);;
gap> [r.generators=[g.1],Size(r.oneCocycles),ForAll(AsList(r.oneCocycles),v->r.complementToCocycle(r.cocycleToComplement(v))=v)];
[ true, 2, true ]
gap> STOP_TEST("pc-cocycles-with-explicit-lifts.tst");
