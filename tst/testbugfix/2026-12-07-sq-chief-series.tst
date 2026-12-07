#@local f,g,t
gap> START_TEST("sq-chief-series");
gap> f:=FreeGroup(2);; g:=f/[f.1^2,f.2^3,(f.1*f.2)^2];;
gap> t:=Immutable([[2,1],[3,1]]);;
gap> Size(SolvableQuotient(g,t).image);
6
gap> STOP_TEST("sq-chief-series");
