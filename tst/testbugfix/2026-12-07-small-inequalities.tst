#@local t,chars,ineq
gap> START_TEST("small-inequalities");
gap> t := CharacterTable(CyclicGroup(12));;
gap> chars := SortedCharacters(t,Irr(t),"degree");;
gap> ineq := Inequalities(t,chars,"small");;
gap> Set(Permut(t,rec(ineq:=ineq))) = Set(PermChars(t));
true
gap> STOP_TEST("small-inequalities");
