#@local g,f,x
gap> START_TEST("transformation-isos-empty-perm-generators");
gap> g := Group([],());;
gap> for f in [IsomorphismTransformationSemigroup(g),IsomorphismTransformationMonoid(g)] do
>      x := Image(f,());
>      Print(Size(Range(f))=1 and x=IdentityTransformation and PreImage(f,x)=(),"\n");
>    od;
true
true
gap> STOP_TEST("transformation-isos-empty-perm-generators");
