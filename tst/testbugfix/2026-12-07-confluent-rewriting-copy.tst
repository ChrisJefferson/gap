#@local f,r,c
gap> START_TEST("confluent-rewriting-copy");
gap> f := FreeSemigroup(2);;
gap> r := KnuthBendixRewritingSystem(f/[[f.1*f.2,f.2],[f.2*f.1,f.1]]);;
gap> c := ConfluentRws(r);;
gap> [IsConfluent(r),IsConfluent(c),ReducedForm(c,f.1^3)=f.1];
[ false, true, true ]
gap> STOP_TEST("confluent-rewriting-copy");
