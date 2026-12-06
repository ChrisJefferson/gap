gap> START_TEST("p-central-series-implicit-trivial.tst");
gap> List(PCentralSeries(Group(())),Size);
[ 1 ]
gap> List(PCentralSeries(CyclicGroup(4)),Size);
[ 4, 2, 1 ]
gap> STOP_TEST("p-central-series-implicit-trivial.tst");
