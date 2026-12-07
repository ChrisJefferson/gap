#@local f,v,m,r
gap> START_TEST("packed-base-domain");
gap> for f in [GF(2),GF(4)] do
>   v := Vector(f,[One(f)]);; m := Matrix(f,[[One(f)]]);;
>   r := GF(2^10);;
>   Print(BaseDomain(ChangedBaseDomain(v,r))=r," ",
>         BaseDomain(ChangedBaseDomain(m,r))=r,"\n");
> od;
true true
true true
gap> STOP_TEST("packed-base-domain");
