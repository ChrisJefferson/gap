#@local F,M,T,m,a,b,e,tree
gap> START_TEST( "magma.tst" );

#
gap> M:= MagmaByMultiplicationTable( [ [ 1, 1 ], [ 1, 1 ] ] );;
gap> IsGeneratorsOfMagmaWithInverses( Elements( M ) );
false

# IsAssociative and IsCommutative
gap> T := [
>   [ 2, 4, 3, 4, 5 ],
>   [ 3, 3, 2, 3, 3 ],
>   [ 5, 5, 5, 4, 4 ],
>   [ 5, 1, 4, 1, 1 ],
>   [ 5, 3, 3, 4, 5 ]
> ];;
gap> M := MagmaByMultiplicationTable(T);
<magma with 5 generators>
gap> IsAssociative(M) or IsCommutative(M);
false
gap> Filtered(Combinations(Elements(M)), x -> Size(x) > 0 and IsAssociative(x));
[ [ m5 ] ]
gap> Filtered(Combinations(Elements(M)), x -> Size(x) > 0 and IsCommutative(x));
[ [ m1 ], [ m1, m5 ], [ m2 ], [ m2, m5 ], [ m3 ], [ m3, m4 ], [ m4 ], [ m5 ] ]
gap> T := [
>   [ 1, 4, 3, 3, 2 ],
>   [ 4, 2, 4, 4, 2 ],
>   [ 3, 4, 3, 4, 1 ],
>   [ 1, 4, 5, 4, 3 ],
>   [ 2, 2, 3, 5, 3 ]
> ];;
gap> M := MagmaByMultiplicationTable(T);
<magma with 5 generators>
gap> IsAssociative(M) or IsCommutative(M);
false
gap> Filtered(Combinations(Elements(M)), x -> Size(x) > 0 and IsAssociative(x));
[ [ m1 ], [ m1, m3 ], [ m2 ], [ m2, m4 ], [ m3 ], [ m4 ] ]
gap> AsSemigroup([Elements(M)[1], Elements(M)[2]]);
fail
gap> AsSemigroup([Elements(M)[1], Elements(M)[3]]);
<semigroup of size 2, with 2 generators>
gap> Filtered(Combinations(Elements(M)), x -> Size(x) > 0 and IsCommutative(x));
[ [ m1 ], [ m1, m2 ], [ m1, m2, m3 ], [ m1, m2, m5 ], [ m1, m3 ], [ m1, m5 ], 
  [ m2 ], [ m2, m3 ], [ m2, m4 ], [ m2, m5 ], [ m3 ], [ m4 ], [ m5 ] ]

#
gap> F := Elements( GL(2,2) );;
gap> IsAssociative( F );
true
gap> IsCommutative( F );
false
gap> Number( Combinations( F, 3 ), IsCommutative );
1
gap> AsSemigroup( F );
<semigroup of size 6, with 2 generators>

#
gap> F := FamilyObj(Integers mod 4);;
gap> List([NearAdditiveMagma, NearAdditiveMagmaWithZero, NearAdditiveGroup],
>         op -> Size(op(F, [])));
[ 0, 1, 1 ]
gap> Size(NearAdditiveGroup(F, [ZmodnZObj(2,4)]));
2

#
gap> ViewObj(NearAdditiveMagmaWithZero(F, [])); Print("\n");
<trivial additive magma-with-zero>
gap> ViewObj(NearAdditiveGroup([ZmodnZObj(2,4)])); Print("\n");
<additive magma-with-inverses with 1 generator>

#
gap> List([AsMagma, AsSemigroup, AsMonoid], op -> op([1,2]));
[ fail, fail, fail ]
gap> List([AsMagma, AsSemigroup, AsMonoid], op -> Size(op([-1,1])));
[ 2, 2, 2 ]

# A submagma contains the whole family exactly when it generates all letters
# and, for words with one, the identity.
gap> m := FreeMagma(2);; a := m.1;; b := m.2;;
gap> List([[a], [a,b,a*b]], gens -> IsWholeFamily(Magma(gens)));
[ false, true ]
gap> m := FreeMagmaWithOne(2);; a := m.1;; b := m.2;;
gap> List([[a,b], [One(m),a,b,a*b]], gens -> IsWholeFamily(Magma(gens)));
[ false, true ]

# The unit has a positive position in the enumerator.
gap> e := Enumerator(FreeMagmaWithOne(2));;
gap> List(e{[1..5]}, ExtRepOfObj);
[ 0, 1, 2, [ 1, 1 ], [ 2, 1 ] ]
gap> List(e{[1..5]}, x -> Position(e,x));
[ 1, 2, 3, 4, 5 ]

# Infinite alphabets enumerate both generators and bracketed products.
gap> m := FreeMagma(infinity);; e := Enumerator(m);;
gap> ForAll([1..30], i -> Position(e,e[i]) = i);
true
gap> a := m.1000 * (m.2 * m.1);; e[Position(e,a)] = a;
true

# An input tree can be reused after creating an immutable word.
gap> tree := [[1,2],1];; a := ObjByExtRep(FamilyObj(m.1),tree);;
gap> tree[1][2] := 1;; ExtRepOfObj(a);
[ [ 1, 2 ], 1 ]
gap> IsMutable(ExtRepOfObj(a)[1]);
false

#
gap> STOP_TEST( "magma.tst" );
