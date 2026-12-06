#@local a,g
gap> START_TEST("slp-matrix-identity.tst");
gap> for a in [[[1,1],[0,1]],IdentityMat(3)] do
>      g:=StraightLineProgGens([a])[1];;
>      Assert(0,One(g)=One(a) and g^0=One(a));
>    od;
gap> STOP_TEST("slp-matrix-identity.tst");
