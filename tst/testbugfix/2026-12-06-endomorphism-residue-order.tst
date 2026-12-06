#@local f,m,h,r
gap> START_TEST("endomorphism-residue-order");
gap> for f in [GF(4),GF(8),GF(9)] do
>      m:=GModuleByMats([[[1,1],[0,1]]*One(f)],f);
>      h:=MTX.HomogeneousComponents(m);
>      r:=SMTX.EndAlgResidue(h[1].component[2]);
>      Print([Length(h),Order(r[1]),r[2]],"\n");
>    od;
[ 1, 3, 3 ]
[ 1, 7, 7 ]
[ 1, 8, 8 ]
gap> STOP_TEST("endomorphism-residue-order");
