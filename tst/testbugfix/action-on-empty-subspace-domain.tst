#@local g,t,a
gap> START_TEST("action-on-empty-subspace-domain.tst");
gap> g := ElementaryAbelianGroup(4);; t := TrivialSubgroup(g);;
gap> for a in [ActionSubspacesElementaryAbelianGroup(g,g,[]),
>              ActionSubspacesElementaryAbelianGroup(g,t),
>              ActionSubspacesElementaryAbelianGroup(g,t,1)] do
>      Print([List(a[1],Size),Source(a[2])=g,IsTrivial(Image(a[2]))],"\n");
>    od;
[ [  ], true, true ]
[ [ 1 ], true, true ]
[ [  ], true, true ]
gap> STOP_TEST("action-on-empty-subspace-domain.tst");
