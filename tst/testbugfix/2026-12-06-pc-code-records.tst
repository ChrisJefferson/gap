#@local a,b
gap> START_TEST("pc-code-records");
gap> a:=rec(code:=0,order:=2,group:="original");; b:=Immutable(rec(code:=0,order:=3));;
gap> [Length(RandomIsomorphismTest([a,b],1)),a.group];
[ 2, "original" ]
gap> STOP_TEST("pc-code-records");
