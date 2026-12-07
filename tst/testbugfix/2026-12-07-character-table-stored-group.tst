#@local g,h,t,new,c
gap> START_TEST("character-table-stored-group");
gap> g:=Group((1,2,3));; h:=Group((4,5,6));; t:=CharacterTable(g);;
gap> c:=List([(),(4,5,6),(4,6,5)],x->ConjugacyClass(h,x));;
gap> SetConjugacyClasses(h,c{[2,3,1]});; LinearCharacters(t);;
gap> new:=CharacterTableWithStoredGroup(h,t,[3,1,2]);;
gap> [IsIdenticalObj(UnderlyingGroup(new),h),ConjugacyClasses(new)=c,IdentificationOfConjugacyClasses(new)];
[ true, true, [ 3, 1, 2 ] ]
gap> ForAll(LinearCharacters(new),x->IsIdenticalObj(UnderlyingCharacterTable(x),new));
true
gap> STOP_TEST("character-table-stored-group");
