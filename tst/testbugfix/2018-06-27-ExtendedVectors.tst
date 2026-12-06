# ExtendedVectors was relying on some specific internal behavior
# of vector space enumerators; but that was brittle, as a change in
# rank can lead to a different enumerator being installed. Make sure
# this is not the case anymore

# This is how you are "supposed" to call ExtendedVectors
gap> V:=GF(3)^0;;
gap> Enumerator(V);
<enumerator of ( GF(3)^0 )>
gap> ExtendedVectors(V);
A( ( GF(3)^0 ) )

# This is what happens if somehow a different enumerator gets installed
gap> V:=GF(3)^0;;
gap> SetEnumerator(V, Immutable( [ Zero( V ) ] ));
gap> Enumerator(V);
[ [  ] ]
gap> ExtendedVectors(V);
A( ( GF(3)^0 ) )

# A proper subspace has its own ordering and omits some ambient vectors.
gap> V:= Subspace(GF(3)^2,[[Z(3)^0,0*Z(3)]]);; A:= ExtendedVectors(V);;
gap> Position(A,ImmutableVector(GF(3),[1,0,1]*Z(3)^0));
2
gap> Position(A,ImmutableVector(GF(3),[0,1,1]*Z(3)^0));
fail

# A packed vector can contain an element outside the prime field.
gap> A:= ExtendedVectors(GF(3)^1);;
gap> Position(A,ImmutableVector(GF(9),[Z(9),One(GF(9))]));
fail
