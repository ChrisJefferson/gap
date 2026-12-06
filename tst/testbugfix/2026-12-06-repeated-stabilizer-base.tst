#@local g,opts
gap> START_TEST("repeated-stabilizer-base");
gap> opts:=rec(base:=[3,3,1,1,2,3],reduced:=false);;
gap> List([Group(()),Group((1,2))],g->BaseStabChain(StabChain(g,opts)));
[ [ 3, 1, 2 ], [ 3, 1, 2 ] ]
gap> STOP_TEST("repeated-stabilizer-base");
