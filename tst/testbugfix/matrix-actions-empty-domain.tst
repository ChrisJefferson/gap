#@local g,h
gap> START_TEST("matrix-actions-empty-domain");
gap> g:=GL(2,2);; h:=ActionHomomorphism(g,[],OnRight,"surjective");;
gap> [Size(Image(h)),Kernel(h)=g,Image(h,g.1)];
[ 1, true, () ]
gap> STOP_TEST("matrix-actions-empty-domain");
