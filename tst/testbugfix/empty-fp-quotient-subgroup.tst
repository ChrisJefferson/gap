#@local g,q,u
gap> START_TEST("empty-fp-quotient-subgroup.tst");
gap> g := FreeGroup(0)/[];; q := GroupWithGenerators([],());;
gap> u := SubgroupOfWholeGroupByQuotientSubgroup(FamilyObj(g),q,q);;
gap> One(g) in u;
true
gap> One(g) in ConjugateGroup(u,One(g));
true
gap> STOP_TEST("empty-fp-quotient-subgroup.tst");
