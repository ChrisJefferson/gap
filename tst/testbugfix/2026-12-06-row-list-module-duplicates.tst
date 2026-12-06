#@local f,b,z
gap> START_TEST("row-list-module-duplicates");
gap> f:=GF(2);; b:=Basis(f^2);; z:=Zero(f^2);;
gap> AsLeftModule(f,[z,z,b[1],b[2]]);
fail
gap> Size(AsLeftModule(f,[z,b[1],b[1]]));
2
gap> STOP_TEST("row-list-module-duplicates");
