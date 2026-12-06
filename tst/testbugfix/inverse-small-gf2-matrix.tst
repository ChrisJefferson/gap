#@local m,a
gap> START_TEST("inverse-small-gf2-matrix.tst");
gap> m := [[One(GF(2))]];; ConvertToMatrixRep(m,2);; MakeImmutable(m);;
gap> a := InverseMutable(m);;
gap> [a=m, IsMutable(a), IsMutable(a[1]), IsMutable(InverseSameMutability(m))];
[ true, true, true, false ]
gap> STOP_TEST("inverse-small-gf2-matrix.tst");
