#@local t
gap> START_TEST("induced-cyclic-empty-classes.tst");
gap> t := CharacterTable(Group((1,2)));;
gap> [ InducedCyclic(t,[]), InducedCyclic(t,[],"all") ];
[ [  ], [  ] ]
gap> List(InducedCyclic(t,[1]),ValuesOfClassFunction);
[ [ 2, 0 ] ]
gap> STOP_TEST("induced-cyclic-empty-classes.tst");
