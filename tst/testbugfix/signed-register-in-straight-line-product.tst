#@local v,x,y
gap> START_TEST("signed-register-in-straight-line-product.tst");
gap> v:=GeneratorsOfGroup(FreeGroup(2));;
gap> x:=StraightLineProgElm(v,StraightLineProgram([[1,1,2,1]],2));;
gap> y:=StraightLineProgElm(v,StraightLineProgram([[1,1,2,1,1,1],[3,-1]],2));;
gap> EvalStraightLineProgElm(x*y)=v[1]*v[2]*(v[1]*v[2]*v[1])^-1;
true
gap> EvalStraightLineProgElm(y*x)=(v[1]*v[2]*v[1])^-1*v[1]*v[2];
true
gap> STOP_TEST("signed-register-in-straight-line-product.tst");
