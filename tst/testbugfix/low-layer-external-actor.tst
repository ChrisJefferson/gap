#@local g,a
gap> START_TEST("low-layer-external-actor.tst");
gap> g := Group((1,2)(3,4),(1,3)(2,4));; a := AlternatingGroup(4);;
gap> SortedList(List(LowLayerSubgroups(a,g,1),Size));
[ 2, 4 ]
gap> SortedList(List(LowLayerSubgroups(g,1),Size));
[ 2, 2, 2, 4 ]
gap> STOP_TEST("low-layer-external-actor.tst");
