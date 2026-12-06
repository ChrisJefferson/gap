#@local v,e
gap> START_TEST("endomorphisms-of-zero-space.tst");
gap> v := TrivialSubspace(Rationals^2);; e := End(Rationals,v);;
gap> [IsFullHomModule(e),Dimension(e),Size(e)];
[ true, 0, 1 ]
gap> Dimension(Hom(GF(3),GF(3)^0,GF(3)^0));
0
gap> STOP_TEST("endomorphisms-of-zero-space.tst");
