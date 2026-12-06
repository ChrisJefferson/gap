#@local g,m,r
gap> START_TEST("cocycle-presentation-from-lifts.tst");
gap> g := AbelianGroup(IsPcGroup,[2,2,5]);; m := Group(g.1*g.2);;
gap> r := OneCocycles([g.3,g.2],m);;
gap> [r.isSplitExtension,Size(r.oneCocycles),Set(AsList(r.oneCocycles),v->Size(r.cocycleToComplement(v)))];
[ true, 2, [ 10 ] ]
gap> STOP_TEST("cocycle-presentation-from-lifts.tst");
