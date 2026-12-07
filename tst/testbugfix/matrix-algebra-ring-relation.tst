#@local r,s,h
gap> START_TEST("matrix-algebra-ring-relation.tst");
gap> r:=SmallRing(4,7);; s:=FullMatrixAlgebra(GF(2),1);;
gap> h:=RingGeneralMappingByImages(r,s,[Zero(r),r.2],[Zero(s),One(s)]);;
gap> Set(KernelOfAdditiveGeneralMapping(h))=Set([Zero(r),r.2]);
true
gap> h:=RingHomomorphismByImages(s,s,[One(s)],[One(s)]);;
gap> ForAll(s,x->Image(h,x)=x);
true
gap> STOP_TEST("matrix-algebra-ring-relation.tst");
