#@local a,g,f,m
gap> START_TEST("module-compatible-pairs-pcgs");
gap> a:=CyclicGroup(4);; g:=Group(Pcgs(a)[1]);; f:=GF(3);;
gap> m:=GModuleByMats(List(Pcgs(g),x->[[(-One(f))^ExponentsOfPcElement(Pcgs(a),x)[1]]]),f);;
gap> [Length(GeneratorsOfGroup(g)),Length(Pcgs(g)),Size(CompatiblePairs(g,m))];
[ 1, 2, 4 ]
gap> STOP_TEST("module-compatible-pairs-pcgs");
