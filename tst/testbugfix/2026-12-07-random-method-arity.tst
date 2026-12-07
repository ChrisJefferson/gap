#@local op
gap> START_TEST("random-method-arity");
gap> op:=NewOperation("RandomMethodArity",[IsRandomSource]);;
gap> InstallOtherMethodWithRandomSource(op,"for a random source and no other arguments",
>      [IsRandomSource],rs->IsIdenticalObj(rs,GlobalMersenneTwister));
gap> op();
true
gap> InstallOtherMethodWithRandomSource(op,"for a random source and three integers",
>      [IsRandomSource,IsInt,IsInt,IsInt],{rs,a,b,c}->[a,b,c]);
gap> op(2,1,3);
[ 2, 1, 3 ]
gap> STOP_TEST("random-method-arity");
