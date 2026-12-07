#@local n,p
gap> START_TEST("empty-tietze-pairs");
gap> for n in [0,1] do
>   p := PresentationFpGroup(FreeGroup(n)/[],0);;
>   Print(TzMostFrequentPairs(p,1),"\n");
>   TzPrintPairs(p);
> od;
[  ]
[  ]
gap> STOP_TEST("empty-tietze-pairs");
