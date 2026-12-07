#@local g, first, second, finish
gap> START_TEST("2026-12-07-dixon-reinitialization.tst");
gap> g := SymmetricGroup(3);;
gap> first := DixonInit(g);; second := DixonInit(g);;
gap> finish := function(d)
>      DixonSplit(d);
>      return List(DixontinI(d), ValuesOfClassFunction);
>    end;;
gap> finish(first) = finish(second);
true
gap> DixonRecord(g).classes = ConjugacyClasses(CharacterTable(g));
true
gap> Length(IrrDixonSchneider(g));
3
gap> STOP_TEST("2026-12-07-dixon-reinitialization.tst");
