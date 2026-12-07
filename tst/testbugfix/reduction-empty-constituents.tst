#@local irr,chars,reduce
gap> START_TEST("reduction-empty-constituents.tst");
gap> irr := Irr(Group((1,2)));; chars := [irr[1],Sum(irr)];;
gap> for reduce in [ReducedCharacters,ReducedClassFunctions] do
>      Print(reduce([],chars) = rec(irreducibles:=Set(irr),remainders:=[]),"\n");
>    od;
true
true
gap> STOP_TEST("reduction-empty-constituents.tst");
