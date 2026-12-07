#@local f,x,y,r
gap> START_TEST("rewriting-overlaps");
gap> f := FreeSemigroup(2);; x := f.1;; y := f.2;;
gap> r := KnuthBendixRewritingSystem(f/[[x^12,x^5],[y,x^6]]);;
gap> AddRuleReduced(r,[x*y,y*x]);; MakeConfluent(r);;
gap> IsConfluent(r) and ReducedForm(r,x^4*y)=ReducedForm(r,y^4);
true
gap> STOP_TEST("rewriting-overlaps");
