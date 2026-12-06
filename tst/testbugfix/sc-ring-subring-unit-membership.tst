#@local r,s
gap> START_TEST("sc-ring-subring-unit-membership.tst");
gap> r:=SmallRing(4,11);; s:=Subring(r,[One(r)]);;
gap> [IsUnit(r,r.2),r.2 in s,IsUnit(s,r.2),IsUnit(s,One(r))];
[ true, false, false, true ]
gap> STOP_TEST("sc-ring-subring-unit-membership.tst");
