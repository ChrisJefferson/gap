#@local f, names
gap> START_TEST("2026-12-07-function-local-names.tst");
gap> f := function(x) local y; y := x; return y; end;;
gap> names := NamesLocalVariablesFunction(f);; Add(names, "extra");
gap> NamesLocalVariablesFunction(f);
[ "x", "y" ]
gap> STOP_TEST("2026-12-07-function-local-names.tst");
