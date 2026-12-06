#@local n,q,p,param,g,id,s
gap> START_TEST("matrix-object-sylow.tst");
gap> for param in [[1,3,2],[2,3,2],[2,3,3],[2,2,3]] do
>      n:=param[1]; q:=param[2]; p:=param[3];
>      id:=NewIdentityMatrix(IsGenericMatrixRep,GF(q),n);
>      g:=Group(List(GeneratorsOfGroup(GL(n,q)),x->Immutable(Matrix(x,id))),id);
>      if not IsNaturalGL(g) then Error("expected full GL"); fi;
>      s:=SylowSubgroup(g,p);
>      if not ForAll(GeneratorsOfGroup(s),x->x in g)
>         or Length(AsList(s))<>p^PValuation(Size(g),p) then Error("Sylow subgroup"); fi;
>    od;
gap> STOP_TEST("matrix-object-sylow.tst");
