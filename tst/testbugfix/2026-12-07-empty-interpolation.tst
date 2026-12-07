#@local f,p
gap> START_TEST("empty-interpolation");
gap> f := GF(4);; p := InterpolatedPolynomial(f,[],[]);;
gap> IsPolynomial(p) and IsZero(p) and Degree(p) < 0;
true
gap> Value(InterpolatedPolynomial(f,[One(f)],[Z(4)]),Zero(f));
Z(2^2)
gap> STOP_TEST("empty-interpolation");
