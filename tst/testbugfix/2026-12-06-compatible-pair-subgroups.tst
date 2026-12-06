#@local g,m,d,z,s
gap> START_TEST("compatible-pair-subgroups");
gap> g:=CyclicGroup(3);; m:=GModuleByMats([[[Z(7)^2]]],GF(7));;
gap> d:=DirectProduct(AutomorphismGroup(g),GL(1,7));;
gap> z:=Embedding(d,2)([[Z(7)]]);; s:=Subgroup(d,[z]);;
gap> CompatiblePairs(g,m,s)=s;
true
gap> s:=Subgroup(d,[z*Embedding(d,1)(First(GeneratorsOfGroup(AutomorphismGroup(g)),x->not IsOne(x)))]);;
gap> CompatiblePairs(g,m,s)=Subgroup(d,[z^2]);
true
gap> STOP_TEST("compatible-pair-subgroups");
