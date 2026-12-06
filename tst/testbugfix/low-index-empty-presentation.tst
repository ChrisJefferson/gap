#@local g,u,it
gap> START_TEST("low-index-empty-presentation.tst");
gap> g := FreeGroup(0)/[];; u := TrivialSubgroup(g);;
gap> it := LowIndexSubgroupsFpGroupIterator(g,u,3,[]);;
gap> NextIterator(it) = g and IsDoneIterator(it);
true
gap> STOP_TEST("low-index-empty-presentation.tst");
