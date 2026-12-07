#@local t,c,roots,r
gap> START_TEST("dn-lattice-remainder");
gap> t := CharacterTable(SymmetricGroup(4));;
gap> c := Irr(t){[2,1,4,5]};;
gap> roots := [c[1]-c[2],c[2]-c[3],c[3]-c[4],-c[3]-c[4]];;
gap> r := DnLattice(t,MatScalarProducts(t,roots,roots),roots);;
gap> r.gram = MatScalarProducts(t,r.remainders,r.remainders);
true
gap> STOP_TEST("dn-lattice-remainder");
