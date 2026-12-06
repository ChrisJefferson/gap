#@local x
gap> START_TEST("float-family-one");
gap> x := NewFloat(IsIEEE754FloatRep,3);;
gap> [ One(FamilyObj(x)) = One(x), x * One(FamilyObj(x)) = x ];
[ true, true ]
gap> STOP_TEST("float-family-one");
