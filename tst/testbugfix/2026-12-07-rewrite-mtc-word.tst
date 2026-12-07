#@local f,g,h,a
gap> START_TEST("rewrite-mtc-word");
gap> f := FreeGroup(2);; g := f/[f.1^3,f.2^2,(f.1*f.2)^2];;
gap> h := Subgroup(g,[g.1]);; a := AugmentedCosetTableMtc(g,h,2,"s");;
gap> [RewriteWord(a,One(f)),Sum(RewriteWord(a,f.1)) mod 3,RewriteWord(a,f.2)];
[ [  ], 1, fail ]
gap> a := AugmentedCosetTableMtc(g,h,2,"s" : cyclic);;
gap> Sum(RewriteWord(a,f.1^-1)) mod 3;
2
gap> STOP_TEST("rewrite-mtc-word");
