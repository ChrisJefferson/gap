#@local g,f,w
gap> START_TEST("abelian-fp-separated-powers.tst");
gap> g := AbelianGroup(IsFpGroup,[2,2]);; f := FreeGroupOfFpGroup(g);;
gap> w := ElementOfFpGroup(FamilyObj(One(g)),(f.1*f.2)^2);;
gap> [w = One(g), Order(w)];
[ true, 1 ]
gap> STOP_TEST("abelian-fp-separated-powers.tst");
