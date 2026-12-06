#@local r
gap> START_TEST("pc-code-zero-iterations");
gap> r:=[rec(code:=0,order:=3),rec(code:=0,order:=3)];;
gap> List([0,1],n->Length(RandomIsomorphismTest(r,n)));
[ 2, 1 ]
gap> STOP_TEST("pc-code-zero-iterations");
