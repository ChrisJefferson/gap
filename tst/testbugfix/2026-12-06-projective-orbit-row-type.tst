#@local state,f,a,g,h
gap> START_TEST("projective-orbit-row-type");
gap> state:=Reset(GlobalMersenneTwister,12);; f:=GF(3);;
gap> a:=NewMatrix(IsGenericMatrixRep,f,2,[[0,1],[2,2]]*One(f));; g:=Group([a],One(a));;
gap> h:=ProjectiveActionHomomorphismMatrixGroup(g);; Order(Image(h,a));
3
gap> Reset(GlobalMersenneTwister,state);;
gap> STOP_TEST("projective-orbit-row-type");
