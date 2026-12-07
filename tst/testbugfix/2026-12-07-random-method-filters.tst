#@local op,filters
gap> START_TEST("random-method-filters");
gap> op:=NewOperation("RandomMethodFilters",[IsRandomSource,IsInt]);;
gap> filters:=Immutable([IsRandomSource,IsInt]);;
gap> InstallOtherMethodWithRandomSource(op,"for a random source and integer",filters,{rs,n}->n+1);
gap> [op(GlobalMersenneTwister,1),op(2),Length(filters)];
[ 2, 3, 2 ]
gap> STOP_TEST("random-method-filters");
