#@local state,g,gens,t,s
gap> START_TEST("quasidihedral-generators");
gap> state := Reset(GlobalMersenneTwister,2);;
gap> g := Group(GeneratorsOfGroup(SmallGroup(16,8)));;
gap> IsQuasiDihedralGroup(g);
true
gap> gens := QuasiDihedralGenerators(g);; t := gens[1];; s := gens[2];;
gap> [Order(t),Order(s),s^t=s^3,Size(Group(t,s))];
[ 2, 8, true, 16 ]
gap> g := Group(GeneratorsOfGroup(SmallGroup(16,8)));;
gap> gens := QuasiDihedralGenerators(g);;
gap> [IsQuasiDihedralGroup(g),List(gens,Order),Size(Group(gens))];
[ true, [ 2, 8 ], 16 ]
gap> Reset(GlobalMersenneTwister,state);;
gap> STOP_TEST("quasidihedral-generators");
