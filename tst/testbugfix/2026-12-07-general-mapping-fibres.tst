#@local g,x,m,f,z,o
gap> START_TEST("general-mapping-fibres");
gap> g := Group((1,2,3));; x := g.1;;
gap> m := GeneralMappingByElements(g,g,[DirectProductElement([(),x])]);;
gap> Set(CoKernelOfMultiplicativeGeneralMapping(m))=[x] and
>    IsEmpty(KernelOfMultiplicativeGeneralMapping(m));
true
gap> f := GF(3);; z := Zero(f);; o := One(f);;
gap> m := GeneralMappingByElements(f,f,[DirectProductElement([o,z])]);;
gap> Set(KernelOfAdditiveGeneralMapping(m))=[o] and
>    IsEmpty(CoKernelOfAdditiveGeneralMapping(m));
true
gap> m := GeneralMappingByElements(g,g,[DirectProductElement([(),()])]);;
gap> IsMagmaWithOne(CoKernelOfMultiplicativeGeneralMapping(m));
true
gap> STOP_TEST("general-mapping-fibres");
