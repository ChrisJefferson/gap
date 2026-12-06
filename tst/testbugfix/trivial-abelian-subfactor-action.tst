#@local m,g,a
gap> START_TEST("trivial-abelian-subfactor-action.tst");
gap> m:=ElementaryAbelianGroup(4);; g:=TrivialSubgroup(m);;
gap> a:=AbelianSubfactorAction(g,m,g);;
gap> [Size(Image(a[1])),DimensionsMat(Image(a[1],One(g))),Size(Image(a[2]))];
[ 1, [ 2, 2 ], 4 ]
gap> STOP_TEST("trivial-abelian-subfactor-action.tst");
