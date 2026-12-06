#@local e
gap> START_TEST("ldexp-large-exponent");
gap> ForAll([2^32,2^100], e -> IsPInfinity(LdExp(1.,e)) and
>        LdExp(-1.,-e)=0. and SignBit(LdExp(-1.,-e)) and LdExp(0.,e)=0.);
true
gap> STOP_TEST("ldexp-large-exponent");
