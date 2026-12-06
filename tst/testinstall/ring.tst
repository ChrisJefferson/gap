#@local residues,even,mats,x,y
gap> START_TEST("ring.tst");

#####################################################################
#
# Tests for IsIntegralRing
#
# Trivial ring
gap> IsIntegralRing( SmallRing(1,1) );
false

# Non-commutative ring
gap> IsIntegralRing( SmallRing(4,7) );
false

# Zero divisors on the diagonal
gap> IsIntegralRing( SmallRing(4,3) );
false

# Zero divisors not on the diagonal
gap> IsIntegralRing( Integers mod 6 );
false

# Integral rings
gap> IsIntegralRing( GF(5) );
true
gap> IsIntegralRing( Integers );
true
gap> IsIntegralRing( Rationals );
true
gap> IsIntegralRing( CF(4) );
true

#
gap> residues := Integers mod 6;;
gap> even := Subring(residues, [2*One(residues)]);;
gap> [IsLeftIdeal(residues,even), IsRightIdeal(residues,even), IsTwoSidedIdeal(residues,even)];
[ true, true, true ]
gap> List([AsLeftIdeal, AsRightIdeal, AsTwoSidedIdeal], op -> op(residues,even) = even);
[ true, true, true ]
gap> IsRightIdeal(even,residues);
false

#
gap> List(Associates(residues,2*One(residues)), Int);
[ 2, 4 ]
gap> Associates(GF(5), Zero(GF(5))) = [Zero(GF(5))];
true

#
gap> mats := FullMatrixAlgebra(GF(2),2);;
gap> x := [[0,0],[0,1]]*One(GF(2));; y := [[0,0],[1,0]]*One(GF(2));;
gap> [IsAssociated(mats,x,y), IsAssociated(mats,x,TransposedMat(y))];
[ true, false ]

#
gap> List([LeftIdealByGenerators, RightIdealByGenerators, TwoSidedIdealByGenerators],
>         op -> AsList(op(GF(4), [])) = [Zero(GF(4))]);
[ true, true, true ]

#
gap> STOP_TEST( "ring.tst" );
