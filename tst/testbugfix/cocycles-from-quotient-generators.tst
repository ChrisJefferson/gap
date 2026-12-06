#@local m,r,v
gap> START_TEST("cocycles-from-quotient-generators.tst");
gap> m := Group((1,2,3));; r := OneCocycles([(1,2)],m);;
gap> List(AsList(r.oneCocycles),v->r.complementToCocycle(r.cocycleToComplement(v))=v);
[ true, true, true ]
gap> Dimension(OneCoboundaries([],m).oneCoboundaries);
0
gap> STOP_TEST("cocycles-from-quotient-generators.tst");
