#@local f,v,m
gap> START_TEST("immutable-base-domain");
gap> f := GF(2);; v := Vector(f,[One(f)]);; m := Matrix(f,[[One(f)]]);;
gap> List([v,m,Immutable(v),Immutable(m)],x->IsMutable(ChangedBaseDomain(x,GF(4))));
[ true, true, false, false ]
gap> STOP_TEST("immutable-base-domain");
