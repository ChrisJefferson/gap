#@local moduli,r,x
gap> START_TEST("sc-ring-moduli-ownership.tst");
gap> moduli:=[4];; r:=RingByStructureConstants(moduli,EmptySCTable(1,0));;
gap> x:=GeneratorsOfRing(r)[1];; moduli[1]:=3;;
gap> [IsZero(4*x),IsZero(3*x),Size(r)];
[ true, false, 4 ]
gap> STOP_TEST("sc-ring-moduli-ownership.tst");
