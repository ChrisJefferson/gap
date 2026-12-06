#@local g, x
gap> START_TEST("elementary-abelian-infinite-generator.tst");
gap> g:=FreeGroup(1);; x:=g.1;;
gap> List([0,1,2,3,4,6],n->HasElementaryAbelianFactorGroup(g,Subgroup(g,[x^n])));
[ false, true, true, true, false, false ]
gap> STOP_TEST("elementary-abelian-infinite-generator.tst");
