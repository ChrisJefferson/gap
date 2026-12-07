#@local family,filter,r
gap> START_TEST("reduced-scalar-product");
gap> family := NewFamily("TestAdditiveRws",IsRewritingSystem);;
gap> family!.underlyingFamily := FamilyObj([1,2]);;
gap> filter := NewFilter("IsTestAdditiveRws",IsRewritingSystem and IsBuiltFromAdditiveMagmaWithInverses);;
gap> r := Objectify(NewType(family,filter and IsComponentObjectRep),rec());;
gap> InstallMethod(ReducedForm,[filter,IsList],{r,v}->List(v,x->x mod 5));
gap> ReducedScalarProduct(r,3,[1,2]);
[ 3, 1 ]
gap> STOP_TEST("reduced-scalar-product");
