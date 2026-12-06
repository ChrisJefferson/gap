#@local v,b,c,h,x,m
gap> START_TEST("linear-map-preimage-range-basis.tst");
gap> v := Rationals^2;; b := Basis(v);; c := Basis(v,Reversed(BasisVectors(b)));;
gap> for m in [IdentityMat(2),[[1,0],[0,0]]] do
>      h := LeftModuleHomomorphismByMatrix(b,m,c);; x := Image(h,[1,0]);
>      Print([x,Image(h,PreImagesRepresentative(h,x))],"\n");
>    od;
[ [ 0, 1 ], [ 0, 1 ] ]
[ [ 0, 1 ], [ 0, 1 ] ]
gap> STOP_TEST("linear-map-preimage-range-basis.tst");
