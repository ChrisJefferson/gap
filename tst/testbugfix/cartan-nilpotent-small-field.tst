#@local t,l
gap> START_TEST("cartan-nilpotent-small-field");
gap> t := EmptySCTable(4,Zero(GF(2)),"antisymmetric");;
gap> SetEntrySCTable(t,1,2,[One(GF(2)),3]);;
gap> SetEntrySCTable(t,1,3,[One(GF(2)),4]);;
gap> l := LieAlgebraByStructureConstants(GF(2),t);;
gap> CartanSubalgebra(l) = l;
true
gap> STOP_TEST("cartan-nilpotent-small-field");
