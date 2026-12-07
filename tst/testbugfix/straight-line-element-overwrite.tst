#@local v,p,x,z
gap> START_TEST("straight-line-element-overwrite.tst");
gap> v:=GeneratorsOfGroup(FreeGroup(2));;
gap> p:=StraightLineProgram([[[1,1,2,1],1],[[2,1,1,-1],2]],2);;
gap> x:=StraightLineProgElm(v,p);; z:=ResultOfStraightLineProgram(p,v);;
gap> [EvalStraightLineProgElm(x^-1)=z^-1,EvalStraightLineProgElm(x*x)=z^2];
[ true, true ]
gap> STOP_TEST("straight-line-element-overwrite.tst");
