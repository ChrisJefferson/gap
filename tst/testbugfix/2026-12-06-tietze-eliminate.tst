#@local f,p
gap> START_TEST("tietze-eliminate");
gap> f := FreeGroup("a","b");;
gap> p := PresentationFpGroup(f/[f.1, f.2^3], 0);;
gap> TzEliminate(p, p!.1);
gap> Length(GeneratorsOfPresentation(p));
1
gap> Size(FpGroupPresentation(p));
3
gap> STOP_TEST("tietze-eliminate");
