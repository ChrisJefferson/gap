#@local f,v,w,d,m,h
gap> START_TEST("linear-maps-with-empty-matrix-dimension.tst");
gap> f := GF(3);;
gap> for d in [[0,0],[0,2],[2,0]] do
>      v := f^d[1]; w := f^d[2]; m := NullMat(d[1],d[2],f);
>      h := LeftModuleHomomorphismByMatrix(Basis(v),m,Basis(w));
>      Print([Source(h)=v,Range(h)=w,Image(h,Zero(v))=Zero(w),
>             Representative(Hom(f,v,w))=h],"\n");
>    od;
[ true, true, true, true ]
[ true, true, true, true ]
[ true, true, true, true ]
gap> STOP_TEST("linear-maps-with-empty-matrix-dimension.tst");
