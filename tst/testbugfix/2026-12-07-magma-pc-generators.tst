#@local g,x,h
gap> START_TEST("2026-12-07-magma-pc-generators.tst");
gap> g:=QuaternionGroup(8);; x:=GeneratorsOfGroup(g)[1];;
gap> h:=MagmaWithInverses([x]);;
gap> AsSSortedList(h)=Set([0..Order(x)-1],i->x^i);
true
gap> AsList(MagmaWithInverses(FamilyObj(g),[]))=[One(g)];
true
gap> STOP_TEST("2026-12-07-magma-pc-generators.tst");
