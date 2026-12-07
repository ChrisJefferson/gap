#@local make,other
gap> START_TEST("anonymous-arithmetic");
gap> make := ArithmeticElementCreator(rec(Addition := \+));;
gap> other := ArithmeticElementCreator(rec());;
gap> UnderlyingElement(make(4) + make(3));
7
gap> IsIdenticalObj(FamilyObj(make(1)), FamilyObj(other(1)));
false
gap> STOP_TEST("anonymous-arithmetic");
