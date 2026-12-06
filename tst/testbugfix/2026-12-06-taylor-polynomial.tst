gap> START_TEST("taylor-polynomial");
gap> List([-1..3],i->CoefficientTaylorSeries([1,2],2,0,i));
[ 0, 1, 2, 0, 0 ]
gap> List([0..3],i->CoefficientTaylorSeries([1,2],2,-1,i));
[ 1, 2, -1, -2 ]
gap> STOP_TEST("taylor-polynomial");
