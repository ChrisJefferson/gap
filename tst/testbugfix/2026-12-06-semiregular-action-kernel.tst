#@local g
gap> START_TEST("semiregular-action-kernel");
gap> g:=Group((1,2));;
gap> [IsSemiRegular(g,[3]), IsRegular(g,[[1,2]],OnSets), IsRegular(g,[1,2])];
[ false, false, true ]
gap> STOP_TEST("semiregular-action-kernel");
