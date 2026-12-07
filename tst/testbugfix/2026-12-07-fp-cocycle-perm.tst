#@local g,m,c,x,iso
gap> START_TEST("fp-cocycle-perm");
gap> g:=CyclicGroup(IsPermGroup,3);; m:=GModuleByMats([IdentityMat(1,GF(3))],GF(3));;
gap> c:=TwoCohomologyGeneric(g,m);; x:=FpGroupCocycle(c,c.zero,true);;
gap> HasIsomorphismPermGroup(x);
true
gap> iso:=IsomorphismPermGroup(x);; [IsPermGroup(Image(iso)),AbelianInvariants(Image(iso))];
[ true, [ 3, 3 ] ]
gap> STOP_TEST("fp-cocycle-perm");
