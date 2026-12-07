#@local t,bounds
gap> START_TEST("trivial-permutation-characters");
gap> t := CharacterTable(Group(()));; bounds := PermBounds(t,0);;
gap> PermChars(t) = [TrivialCharacter(t)];
true
gap> PermChars(t,rec(degree:=1,bounds:=bounds)) = PermChars(t);
true
gap> PermChars(t,2);
[  ]
gap> STOP_TEST("trivial-permutation-characters");
