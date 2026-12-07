#@local m,a,s
gap> START_TEST("2026-12-07-inverses-of-magma-products.tst");
gap> m:=MagmaWithInversesByMultiplicationTable(
>    [[1,2,3,4,5],[2,4,1,2,2],[3,1,2,2,2],[4,2,2,2,1],[5,2,2,1,2]]);;
gap> a:=MagmaElement(m,2);; s:=SubmagmaWithInverses(m,[a]);;
gap> Inverse(a*a) in s;
true
gap> Size(MagmaWithOne(GeneratorsOfMagmaWithOne(s)));
5
gap> Size(MagmaWithOne([a,Inverse(a)]));
4
gap> STOP_TEST("2026-12-07-inverses-of-magma-products.tst");
