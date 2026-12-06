gap> f := PurePadicNumberFamily(3, 4);; x := PadicNumber(f, 3);;
gap> z := Zero(x);; zs := [z, x-x, ShiftedPadicNumber(z, -2)];;
gap> Length(Set(zs));
1
gap> ForAll(zs, a -> ForAll([1/x, x, z], b ->
>       (a < b) = (z < b) and (b < a) = (b < z)));
true
