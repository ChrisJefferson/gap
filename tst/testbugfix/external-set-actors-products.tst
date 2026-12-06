#@local g,a,b,x,f
gap> START_TEST("external-set-actors-products");
gap> a:=(1,2,3);; b:=(2,3);; g:=Group(a,b);;
gap> x:=ExternalSet(g,[1..3],[a,b],[a^-1,b],OnPoints);; f:=FunctionAction(x);;
gap> [f(1,One(g)),f(1,a*b),f(1,b*a),f(1,a^-1)] = [1,1^(a^-1*b),1^(b*a^-1),1^a];
true
gap> STOP_TEST("external-set-actors-products");
