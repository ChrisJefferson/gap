#@local f
gap> START_TEST("enumerate-field-over-itself");
gap> f:=FieldOverItselfByGenerators([Z(4)]);;
gap> Set(AsList(f))=AsSSortedList(GF(4)) and AsSSortedList(f)=AsSSortedList(GF(4));
true
gap> STOP_TEST("enumerate-field-over-itself");
