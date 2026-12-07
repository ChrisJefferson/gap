#@local f,r
gap> START_TEST("add-rule-unreduced");
gap> f := FreeSemigroup(2);;
gap> r := KnuthBendixRewritingSystem(f/[[f.1^5,f.1^2],[f.1^2,f.2]]);;
gap> AddRuleReduced(r,[f.1,f.1]);;
gap> IsReduced(r);
false
gap> MakeConfluent(r);; ReducedForm(r,f.1*f.2^2)=ReducedForm(r,f.2);
true
gap> STOP_TEST("add-rule-unreduced");
