#@local g
gap> START_TEST("radical-normalizer-whole-group.tst");
gap> g:=Group((1,2,3));; NormalizerViaRadical(g,g)=g;
true
gap> g:=CyclicGroup(6);; NormalizerViaRadical(g,Subgroup(g,GeneratorsOfGroup(g)))=g;
true
gap> STOP_TEST("radical-normalizer-whole-group.tst");
