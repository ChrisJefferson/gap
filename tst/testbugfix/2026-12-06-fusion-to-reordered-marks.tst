#@local g,c,t,u,f,p
gap> START_TEST("fusion-to-reordered-marks");
gap> g:=DihedralGroup(8);; c:=CharacterTable(g);; t:=TableOfMarksByLattice(g);;
gap> f:=FusionCharTableTom(c,t);; p:=(2,3);; u:=SortedTom(t,p);;
gap> [IsList(f),FusionCharTableTom(c,u)=OnTuples(f,p)];
[ true, true ]
gap> STOP_TEST("fusion-to-reordered-marks");
