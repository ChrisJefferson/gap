#@local t,a
gap> START_TEST("nonreal-character-scalar-product-tests.tst");
gap> t := CharacterTable(CyclicGroup(3));;
gap> a := First(Irr(t),c->ForAny(c,v->not IsRat(v)));;
gap> [ IntScalarProducts(t,[a],a/2), NonnegIntScalarProducts(t,[a],-a) ];
[ false, false ]
gap> NonnegIntScalarProducts(t,[a],2*a);
true
gap> STOP_TEST("nonreal-character-scalar-product-tests.tst");
