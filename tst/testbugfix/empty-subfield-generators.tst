gap> START_TEST("empty-subfield-generators");
gap> List([GF(4),GF(9)],f->Size(SubfieldNC(f,[]))=Size(Subfield(f,[])));
[ true, true ]
gap> STOP_TEST("empty-subfield-generators");
