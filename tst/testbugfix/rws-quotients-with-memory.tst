#@local gens,mem,op,x
gap> START_TEST("rws-quotients-with-memory.tst");
gap> gens:=GeneratorsOfGroup(DihedralGroup(8)){[1,2]};;
gap> mem:=GeneratorsWithMemory(gens);;
gap> for op in [\/,LeftQuotient,Comm,\^] do
>      x:=CallFuncList(op,mem);
>      Assert(0,IsObjWithMemory(x) and StripMemory(x)=CallFuncList(op,gens));
>    od;
gap> STOP_TEST("rws-quotients-with-memory.tst");
