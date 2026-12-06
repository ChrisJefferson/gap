#@local g
gap> START_TEST("intermediate-subgroups-equal-endpoints.tst");
gap> g := Group((1,2,3));;
gap> IntermediateSubgroups(g,Subgroup(g,[(1,3,2)]));
rec( inclusions := [  ], subgroups := [  ] )
gap> IntermediateSubgroups(g,TrivialSubgroup(g));
rec( inclusions := [ [ 0, 1 ] ], subgroups := [  ] )
gap> STOP_TEST("intermediate-subgroups-equal-endpoints.tst");
