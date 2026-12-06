#@local f,e,a,m,b,c,q
gap> START_TEST("meataxe-factor-complement.tst");
gap> f:=GF(3);; e:=IdentityMat(3,f);; a:=DiagonalMat([1,1,2]*One(f));;
gap> m:=GModuleByMats([a],f);; b:=[e[1]];; c:=[e[2]+e[3],e[3]];;
gap> q:=MTX.InducedActionFactorMatrix(a,b,c);;
gap> [q=[[1,1],[0,2]]*One(f),MTX.Generators(MTX.InducedActionFactorModule(m,b,c))=[q]];
[ true, true ]
gap> STOP_TEST("meataxe-factor-complement.tst");
