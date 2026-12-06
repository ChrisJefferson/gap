#@local f,z,v
gap> START_TEST("zero-row-list-module");
gap> f:=GF(3);; z:=Zero(f^2);; v:=AsLeftModule(f,[z]);;
gap> [Dimension(v),AsList(v),AsLeftModule(f,[Basis(f^2)[1]])];
[ 0, [ [ 0*Z(3), 0*Z(3) ] ], fail ]
gap> STOP_TEST("zero-row-list-module");
