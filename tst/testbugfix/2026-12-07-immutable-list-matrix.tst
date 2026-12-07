#@local q,f,m,result
gap> START_TEST("immutable-list-matrix");
gap> for f in [GF(512),GF(289)] do
>      q:=Characteristic(f); m:=NewIdentityMatrix(DefaultMatrixRepForBaseDomain(GF(q),2),GF(q),2);
>      result:=ImmutableMatrix(f,m);
>      if not IsMatrix(result) or IsMutable(result) or result<>IdentityMat(2,f) then Error("list matrix"); fi;
>    od;
gap> STOP_TEST("immutable-list-matrix");
