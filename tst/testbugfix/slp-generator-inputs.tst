#@local base,g,gens,m,s
gap> START_TEST("slp-generator-inputs.tst");
gap> base:=[1];; g:=StraightLineProgGens([(1,2)],base)[1];; Remove(base);;
gap> IsOne(g);
false
gap> gens:=[(1,2)];; s:=StraightLineProgElm(gens,StraightLineProgram([[1,1]]));; gens[1]:=();;
gap> EvalStraightLineProgElm(s);
(1,2)
gap> m:=[[1,1],[0,1]];; g:=StraightLineProgGens([m])[1];; m[1][2]:=0;;
gap> EvalStraightLineProgElm(g)[1][2];
1
gap> STOP_TEST("slp-generator-inputs.tst");
