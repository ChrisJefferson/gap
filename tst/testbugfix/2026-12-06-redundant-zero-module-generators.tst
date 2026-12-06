#@local v
gap> START_TEST("redundant-zero-module-generators");
gap> v:=LeftModuleByGenerators(Rationals,[[],[]],[]);;
gap> [Dimension(v),BasisVectors(Basis(v)),Coefficients(Basis(v),[])];
[ 0, [  ], [  ] ]
gap> Dimension(LeftModuleByGenerators(Rationals,[[0],[1]],[0]));
1
gap> STOP_TEST("redundant-zero-module-generators");
