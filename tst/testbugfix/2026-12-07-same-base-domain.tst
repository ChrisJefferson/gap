#@local r,v,m,w,n
gap> START_TEST("same-base-domain");
gap> r := Integers mod 8;; v := NewVector(IsZmodnZVectorRep,r,[One(r)]);;
gap> m := NewMatrix(IsZmodnZMatrixRep,r,1,[v]);;
gap> w := ChangedBaseDomain(v,r);; n := ChangedBaseDomain(m,r);;
gap> IsZmodnZVectorRep(w) and IsZmodnZMatrixRep(n);
true
gap> w[1] := Zero(r);; n[1,1] := Zero(r);; [v[1],m[1,1]]=[One(r),One(r)];
true
gap> STOP_TEST("same-base-domain");
