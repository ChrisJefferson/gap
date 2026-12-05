#@local A,Fam7,Fam8,Famp,G,R,enum,l,len,m,m2,m3,m4,one,p
#@local rings,x,z0,z1,z2,z3,i,a,b,y
gap> START_TEST("polyrat.tst");

#
gap> ApproximateRoot(2,2);
779770732423810/551381172667677
gap> ApproximateRoot(2,2)^2-2;
-183963906236558/304021197572382638000680576329
gap> ApproximateRoot(2,2,20);
61816429438630776653272737/43710816444795547405901687
gap> ApproximateRoot(2,2);
779770732423810/551381172667677

# scalar times polynomial over a ring with zero divisors
gap> x:=Indeterminate(Integers mod 4,"x");;
gap> p:=ZmodnZObj(2,4)*(2*x+1);
ZmodnZObj(2,4)
gap> DegreeOfLaurentPolynomial(p);
0
gap> R:=Integers mod 6;; x:=Indeterminate(R,"x");; y:=Indeterminate(R,"y");;
gap> ZmodnZObj(3,6)*(2*x*y+One(R));
ZmodnZObj(3,6)

# Discriminant of a polynomial not involving the indeterminate. Not over
# Rationals: earlier tests mark its zero polynomial univariate, which hides
# the bug.
gap> x:=Indeterminate(GF(1009),1);; y:=Indeterminate(GF(1009),2);;
gap> Discriminant(x*y+1, 3);
0*Z(1009)

# The weighted norm includes the zero polynomial.
gap> x:=Indeterminate(Rationals,1);; List([Zero(x),3*x],BombieriNorm);
[ 0, 3 ]

# The one-argument discriminant returns a scalar at zero.
gap> Discriminant(Zero(x)) = 0;
true

# In characteristic two the discriminant of a quadratic is its linear coefficient squared.
gap> x:=Indeterminate(GF(4),1);; y:=Indeterminate(GF(4),2);;
gap> Discriminant(Z(4)*x*(x+1)) = Z(4)^2;
true
gap> IsOne(Discriminant(y*x^2+x,x));
true

# The polynomial lcm uses the standard associate in either argument order.
gap> x:=X(Rationals,1);; y:=X(Rationals,2);; R:=PolynomialRing(Rationals,[x,y]);;
gap> Lcm(R,2*(x+y),-3*(x+y)*y) = (x+y)*y;
true
gap> Lcm(R,Zero(x),Zero(x)) = Zero(x);
true

# The gcd with zero is the standard associate, including over an extension field.
gap> Gcd(R,Zero(x),2*(x+y)) = x+y;
true
gap> for A in [Rationals,GF(5),GF(4)] do
>      x:=X(A,1);; p:=x;;
>      if IsFinite(A) then p:=Z(Size(A))*p; else p:=2*p; fi;
>      Assert(0,Gcd(p,Zero(x))=x and Gcd(Zero(x),p)=x);
>    od;

#
gap> STOP_TEST("polyrat.tst");
