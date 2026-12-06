#@local f,v,w,t
gap> START_TEST("zero-tensor-factor");
gap> f:=GF(2);; v:=TrivialSubspace(f^2);; w:=f^3;;
gap> for t in [TensorProduct(v,w),TensorProduct(w,v)] do
>      Print([Dimension(t),Size(t),IsTensorElement(Zero(t))],"\n");
>    od;
[ 0, 1, true ]
[ 0, 1, true ]
gap> STOP_TEST("zero-tensor-factor");
