#@local g,q,u
gap> START_TEST("closure-empty-fp-subgroup.tst");
gap> g:=FreeGroup(0)/[];; q:=GroupWithGenerators([],());;
gap> u:=SubgroupOfWholeGroupByCosetTable(FamilyObj(g),[]);;
gap> ClosureGroup(u,One(g))=u;
true
gap> u:=SubgroupOfWholeGroupByQuotientSubgroup(FamilyObj(g),q,q);;
gap> ClosureGroup(u,One(g))=u;
true
gap> STOP_TEST("closure-empty-fp-subgroup.tst");
