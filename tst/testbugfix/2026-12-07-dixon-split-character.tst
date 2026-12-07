#@local g,d,chi
gap> START_TEST("dixon-split-character");
gap> g := DihedralGroup(18);; d := DixonInit(g);;
gap> chi := ValuesOfClassFunction(First(Irr(g),x -> Degree(x)=2));;
gap> SplitCharacters(d,[chi]) = [chi];
true
gap> STOP_TEST("dixon-split-character");
