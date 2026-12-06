#@local g
gap> START_TEST("rank-trivial-special-pcgs.tst");
gap> g:=TrivialGroup(IsPcGroup);; SpecialPcgs(g);;
gap> RankPGroup(g);
0
gap> g:=AbelianGroup([2,2]);; SpecialPcgs(g);;
gap> RankPGroup(g);
2
gap> STOP_TEST("rank-trivial-special-pcgs.tst");
