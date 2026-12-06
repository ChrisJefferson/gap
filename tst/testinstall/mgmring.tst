#@local centre,img,m,membrm,r,rembrm,rm,M,rmgens,preimgs,elm,meth,sub
gap> START_TEST("mgmring.tst");

#
gap> r:= GF(3);;
gap> m:= Group( (1,2,3), (1,2) );;
gap> rm:= FreeMagmaRing( r, m );
<algebra-with-one over GF(3), with 2 generators>
gap> ElementOfMagmaRing( ElementsFamily( FamilyObj( rm ) ), 0*Z(3),
>    [ 0, 1, 1, 1, -1, 1, -1 ]*Z(3)^0,
>    [ (), (2,3), (1,2,3), (2,3), (1,2), (1,2), (1,3,2) ] );
(Z(3))*(2,3)+(Z(3)^0)*(1,2,3)+(Z(3))*(1,3,2)
gap> IsGroupRing( rm );
true
gap> centre:= Centre( rm );
<algebra-with-one of dimension 3 over GF(3)>
gap> AsSet( GeneratorsOfAlgebra( centre ) );
[ (Z(3)^0)*(), (Z(3)^0)*(2,3)+(Z(3)^0)*(1,2)+(Z(3)^0)*(1,3), 
  (Z(3)^0)*(1,2,3)+(Z(3)^0)*(1,3,2) ]
gap> membrm:= Embedding( m, rm );;
gap> img:= Image( membrm, (1,2) );
(Z(3)^0)*(1,2)
gap> PreImagesRepresentative( membrm, img );
(1,2)
gap> rembrm:= Embedding( r, rm );;
gap> ForAll([PreImagesRepresentative,PreImagesRepresentativeNC], f -> f(rembrm,Zero(rm)) = Zero(r));
true
gap> ForAll([PreImagesElm,PreImagesElmNC], f -> f(rembrm,Zero(rm)) = [Zero(r)]);
true
gap> img:= Image( rembrm, Z(3) );
(Z(3))*()
gap> PreImagesRepresentative( rembrm, img );
Z(3)

# infinite group and ring
gap> r:= Rationals;;
gap> M:= GL( 2, Integers );;
gap> m:= SL( 2, Integers );;
gap> rm:= GroupRing( r, m );;

# arithmetics (vs. list arithmetics)
gap> M.1 + One( rm );
(1)*[ [ 0, 1 ], [ 1, 0 ] ]+(1)*[ [ 1, 0 ], [ 0, 1 ] ]
gap> M.1 - One( rm );
(1)*[ [ 0, 1 ], [ 1, 0 ] ]+(-1)*[ [ 1, 0 ], [ 0, 1 ] ]
gap> M.1 * One( rm );
(1)*[ [ 0, 1 ], [ 1, 0 ] ]
gap> One( rm ) + M.1;
(1)*[ [ 0, 1 ], [ 1, 0 ] ]+(1)*[ [ 1, 0 ], [ 0, 1 ] ]
gap> One( rm ) - M.1;
(-1)*[ [ 0, 1 ], [ 1, 0 ] ]+(1)*[ [ 1, 0 ], [ 0, 1 ] ]
gap> One( rm ) * M.1;
(1)*[ [ 0, 1 ], [ 1, 0 ] ]

# embedding of the group
gap> membrm:= Embedding( m, rm );;
gap> rmgens:= GeneratorsOfAlgebra( rm );;
gap> preimgs:= List( rmgens, x -> PreImagesRepresentative( membrm, x ) );;
gap> IsSubset( m, preimgs );
true
gap> Concatenation( List( rmgens, x -> PreImagesElm( membrm, x ) ) ) = preimgs;
true
gap> PreImagesRepresentative( membrm, 2 * One( rm ) );
fail
gap> PreImagesElm( membrm, 2 * One( rm ) );
[  ]
gap> M.1 in m;
false
gap> elm:= M.1 * One( rm );
(1)*[ [ 0, 1 ], [ 1, 0 ] ]
gap> elm in Range( membrm );
false
gap> PreImagesRepresentative( membrm, elm );
Error, <elm> is not in the range of the mapping <emb>
gap> PreImagesElm( membrm, elm );
Error, <elm> is not in the range of mapping <emb>

# embedding of the ring
gap> rembrm:= Embedding( r, rm );;
gap> PreImagesElm( rembrm, 2 * One( rm ) );
[ 2 ]
gap> PreImagesRepresentative( rembrm, 2 * One( rm ) );
2
gap> PreImagesRepresentative( rembrm, 2 * rmgens[2] );
fail
gap> PreImagesElm( rembrm, 2 * rmgens[2] );
[  ]
gap> elm:= E(4) * One( rm );
(E(4))*[ [ 1, 0 ], [ 0, 1 ] ]
gap> elm in Range( rembrm );
false
gap> PreImagesRepresentative( rembrm, elm );
Error, <elm> is not in the range of the mapping <emb>
gap> PreImagesElm( rembrm, elm );
Error, <elm> is not in the range of mapping <emb>

#
gap> r:= GF(4);; m:= SymmetricGroup(3);; rm:= GroupRing(r,m);;
gap> sub:= Embedding(Group((1,2)),rm);; elm:= Image(Embedding(m,rm),(1,3));;
gap> [PreImagesElm(sub,elm),PreImagesRepresentative(sub,elm)];
[ [  ], fail ]
gap> sub:= Embedding(Subring(r,[One(r)]),rm);; elm:= Z(4)*One(rm);;
gap> [PreImagesElm(sub,elm),PreImagesRepresentative(sub,elm)];
[ [  ], fail ]

# Killing the only basis vector gives a singleton over an infinite field.
gap> rm:= MagmaRingModuloSpanOfZero(Rationals,Group(()),());;
gap> [IsFinite(rm),Dimension(rm),Size(rm)];
[ true, 0, 1 ]

# A coefficient ring can itself be a proper subring with a parent.
gap> r:= Subring(GF(4),[One(GF(4))]);; rm:= GroupRing(r,Group((1,2)));;
gap> Image(Embedding(r,rm),One(r)) = One(rm);
true
gap> rm:= GroupRing(GF(4),Group(()));; Image(Embedding(GF(2),rm),One(GF(2))) = One(rm);
true

#
gap> STOP_TEST("mgmring.tst");
