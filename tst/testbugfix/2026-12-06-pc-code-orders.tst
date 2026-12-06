#@local r
gap> START_TEST("pc-code-orders");
gap> r:=List([2,3,2],n->rec(code:=0,order:=n));;
gap> List(RandomIsomorphismTest(r,1),x->x.order);
[ 2, 3 ]
gap> STOP_TEST("pc-code-orders");
