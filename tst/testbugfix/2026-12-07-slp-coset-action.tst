#@local p,h,c
gap> START_TEST("slp-coset-action");
gap> p := StraightLineProgGens([(1,2)])[1];;
gap> h := Group((1,2));; c := RightCoset(h,());;
gap> c*p = c;
true
gap> IsIdenticalObj(()*p,p) and IsIdenticalObj(p*(),p);
true
gap> STOP_TEST("slp-coset-action");
