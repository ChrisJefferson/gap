#@local fam,filter,rws
gap> START_TEST("additive-rewriting-zero");
gap> fam:=NewFamily("AdditiveRewritingZeroTestFamily",IsRewritingSystem);;
gap> filter:=NewFilter("IsAdditiveRewritingZeroTest");;
gap> rws:=Objectify(NewType(fam,filter and IsRewritingSystem and
>        IsBuiltFromAdditiveMagmaWithInverses and IsAttributeStoringRep),rec());;
gap> SetUnderlyingFamily(rws,FamilyObj(0));;
gap> InstallMethod(ReducedForm,[IsRewritingSystem and filter,IsInt],{r,x}->x mod 3);
gap> ReducedZero(rws);
0
gap> STOP_TEST("additive-rewriting-zero");
