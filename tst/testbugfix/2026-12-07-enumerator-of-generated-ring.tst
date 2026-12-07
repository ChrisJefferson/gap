#@local f,a,z,r
gap> START_TEST("enumerator-of-generated-ring");
gap> f := GF(4);; a := Z(4);; z := Zero(f);;
gap> r := Ring([DirectProductElement([a,z]),DirectProductElement([z,a])]);;
gap> Set(Enumerator(r),p -> [p[1],p[2]]) = Set(Cartesian(f,f));
true
gap> STOP_TEST("enumerator-of-generated-ring");
