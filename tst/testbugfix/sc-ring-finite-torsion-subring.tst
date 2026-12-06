#@local r,s,z
gap> START_TEST("sc-ring-finite-torsion-subring.tst");
gap> r:=RingByStructureConstants([0,4],EmptySCTable(2,0));;
gap> s:=Subring(r,[r.2]);; [Size(s),Characteristic(s)];
[ 4, 4 ]
gap> s:=Subring(r,[2*r.2]);; [Characteristic(s),Size(s)];
[ 2, 2 ]
gap> z:=Subring(r,[Zero(r)]);; [Characteristic(z),Size(z)];
[ 1, 1 ]
gap> STOP_TEST("sc-ring-finite-torsion-subring.tst");
