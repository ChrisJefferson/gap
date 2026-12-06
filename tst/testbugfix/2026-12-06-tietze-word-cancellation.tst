#@local f,gens
gap> START_TEST("tietze-word-cancellation");
gap> f := FreeGroup("a","b","c");;
gap> gens := [f.3, f.1];;
gap> AbstractWordTietzeWord([1,2,-2,-1], gens) = One(f);
true
gap> AbstractWordTietzeWord([2,-1,1,2], gens) = f.1^2;
true
gap> STOP_TEST("tietze-word-cancellation");
