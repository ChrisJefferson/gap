#@local f,p,x
gap> START_TEST("silent-tietze-generator");
gap> f := FreeGroup("a");;
gap> p := PresentationFpGroup(f/[f.1^3], 0);;
gap> AddGenerator(p);
gap> x := Last(GeneratorsOfPresentation(p));;
gap> AddRelator(p, x / p!.1);
gap> Size(FpGroupPresentation(p));
3
gap> STOP_TEST("silent-tietze-generator");
