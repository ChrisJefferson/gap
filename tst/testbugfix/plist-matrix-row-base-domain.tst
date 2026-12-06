#@local v,m
gap> START_TEST("plist-matrix-row-base-domain.tst");
gap> v := NewVector(IsPlistVectorRep,Cyclotomics,[1,0]);;
gap> m := NewMatrix(IsPlistMatrixRep,Rationals,2,[v]);;
gap> [BaseDomain(m[1])=Rationals, Unpack(m), BaseDomain(v)=Cyclotomics];
[ true, [ [ 1, 0 ] ], true ]
gap> STOP_TEST("plist-matrix-row-base-domain.tst");
