#@local f,u
gap> START_TEST("machine-float-subnormal");
gap> f := r -> NewFloat(IsIEEE754FloatRep,r);; u := LdExp(1.,-1074);;
gap> [ f(2^-1023) = LdExp(1.,-1023), f(-2^-1074) = -u ];
[ true, true ]
gap> [ f(2^-1075) = 0., f(3*2^-1075) = 2*u, SignBit(f(-2^-1100)) ];
[ true, true, true ]
gap> STOP_TEST("machine-float-subnormal");
