gap> START_TEST("shanks-nonunit");
gap> List([1,2,4,0,3],x->LogModShanks(x,2,8));
[ 0, 1, 2, 3, fail ]
gap> 2^LogModShanks(8,2,14) mod 14;
8
gap> STOP_TEST("shanks-nonunit");
