#@local g,u,r,s,op,x
gap> START_TEST("rees-subgroup-generators");
gap> g:=Group((1,2));; u:=TrivialSubgroup(g);;
gap> for op in [[ReesMatrixSemigroup,ReesMatrixSubsemigroup],
>              [ReesZeroMatrixSemigroup,ReesZeroMatrixSubsemigroup]] do
>      r:=op[1](g,[[(1,2)]]);; s:=op[2](r,[1],u,[1]);;
>      x:=RMSElement(r,1,(),1);; Print([x in s,x*x in s,Size(s)],"\n");
>    od;
[ true, true, 2 ]
[ true, true, 2 ]
gap> r:=ReesZeroMatrixSemigroup(g,[[(1,2),()],[0,(1,2)]]);;
gap> x:=GeneratorsOfReesZeroMatrixSemigroup(r,[1,2],u,[1,2]);;
gap> [Length(x),Size(Semigroup(x))];
[ 3, 9 ]
gap> STOP_TEST("rees-subgroup-generators");
