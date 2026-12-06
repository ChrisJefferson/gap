#@local g,id
gap> START_TEST("kuk-empty-generators.tst");
gap> g := Group([],());; id := IdentityMapping(g);;
gap> KuKGenerators(g,id,id);
[  ]
gap> STOP_TEST("kuk-empty-generators.tst");
