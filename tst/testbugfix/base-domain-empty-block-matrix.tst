#@local z
gap> START_TEST("base-domain-empty-block-matrix.tst");
gap> z:=BlockMatrix([],2,3,1,2,Zero(GF(3)));;
gap> [BaseDomain(z)=BaseDomain(NullMat(2,6,GF(3))),IsZero(z)];
[ true, true ]
gap> STOP_TEST("base-domain-empty-block-matrix.tst");
