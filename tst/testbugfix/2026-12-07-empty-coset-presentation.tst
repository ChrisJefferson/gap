#@local g,f,p
gap> START_TEST("empty-coset-presentation");
gap> g := GroupByGenerators([],());; f := FreeGroup(0);;
gap> for p in [PresentationViaCosetTable(g),PresentationViaCosetTable(g,f,[One(f)])] do
>   Print([Length(GeneratorsOfPresentation(p)), Size(FpGroupPresentation(p))],"\n");
> od;
[ 0, 1 ]
[ 0, 1 ]
gap> STOP_TEST("empty-coset-presentation");
