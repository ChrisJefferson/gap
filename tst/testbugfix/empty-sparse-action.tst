#@local g,h
gap> START_TEST("empty-sparse-action");
gap> g:=Group((1,2));; h:=SparseActionHomomorphism(g,[],OnPoints);;
gap> [Size(Image(h)),Kernel(h)=g,IsEmpty(HomeEnumerator(UnderlyingExternalSet(h)))];
[ 1, true, true ]
gap> STOP_TEST("empty-sparse-action");
