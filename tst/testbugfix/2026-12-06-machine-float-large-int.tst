#@local f
gap> START_TEST("machine-float-large-int");
gap> f := n -> NewFloat(IsIEEE754FloatRep,n);;
gap> [ IsPInfinity(f(2^1040)), IsNInfinity(f(-2^1100)) ];
[ true, true ]
gap> [ f(2^88+2^35) = LdExp(1.,88), f(2^88+2^35+1) = LdExp(1.,88)+2.^36 ];
[ true, true ]
gap> STOP_TEST("machine-float-large-int");
