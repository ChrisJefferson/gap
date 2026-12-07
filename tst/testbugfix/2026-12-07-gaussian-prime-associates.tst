gap> START_TEST("gaussian-prime-associates");
gap> List([3,-3,3*E(4),-3*E(4),-5,5*E(4),1+E(4)], x -> IsPrime(GaussianIntegers,x));
[ true, true, true, true, false, false, true ]
gap> STOP_TEST("gaussian-prime-associates");
