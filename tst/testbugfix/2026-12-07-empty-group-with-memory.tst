#@local g,m,e
gap> START_TEST("empty-group-with-memory");
gap> g := GroupByGenerators([],());; m := GroupWithMemory(g);;
gap> e := One(m);;
gap> IsEmpty(GeneratorsOfGroup(m)) and Size(m)=1 and IsObjWithMemory(e);
true
gap> StripMemory(e*e)=() and ResultOfStraightLineProgram(SLPOfElm(e),[()])=();
true
gap> STOP_TEST("empty-group-with-memory");
