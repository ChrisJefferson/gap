#@local x
gap> START_TEST("empty-display-name");
gap> x := FreeGroup(1).1;; SetNameObject(x,[]);
gap> Print("<"); ViewObj(x); Print(">\n");
<>
gap> String(x) = "";
true
gap> SetNameObject(x,fail);
gap> STOP_TEST("empty-display-name");
