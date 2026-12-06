#@local f,a,b
gap> START_TEST("parallel-sort-long-shadow");
gap> for f in [SortParallel,StableSortParallel] do
>      a:=[2,1]; b:="abc"; f(a,b); Print([a,b],"\n");
>      f(a,b,{x,y}->x>y); Print([a,b],"\n");
>    od;
[ [ 1, 2 ], "bac" ]
[ [ 2, 1 ], "abc" ]
[ [ 1, 2 ], "bac" ]
[ [ 2, 1 ], "abc" ]
gap> STOP_TEST("parallel-sort-long-shadow");
