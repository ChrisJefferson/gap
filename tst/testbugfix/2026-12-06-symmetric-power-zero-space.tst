#@local v,t
gap> START_TEST("symmetric-power-zero-space");
gap> v:=TrivialSubspace(GF(3)^2);;
gap> t:=SymmetricPower(v,2);; [Dimension(t),Size(t),IsSymmetricPowerElement(Zero(t))];
[ 0, 1, true ]
gap> STOP_TEST("symmetric-power-zero-space");
