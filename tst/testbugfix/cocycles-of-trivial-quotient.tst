#@local g,r,b,z
gap> START_TEST("cocycles-of-trivial-quotient.tst");
gap> for g in [CyclicGroup(3),Group((1,2,3))] do
>      r := OneCocycles(g,g); b := OneCoboundaries(g,g); z := Zero(r.oneCocycles);
>      Print([r.isSplitExtension,Dimension(r.oneCocycles),Dimension(b.oneCoboundaries),
>             Size(r.cocycleToComplement(z)),r.complementToCocycle(r.complement)=z,
>             b.listToCocycle(b.cocycleToList(z))=z],"\n");
>    od;
[ true, 0, 0, 1, true, true ]
[ true, 0, 0, 1, true, true ]
gap> STOP_TEST("cocycles-of-trivial-quotient.tst");
