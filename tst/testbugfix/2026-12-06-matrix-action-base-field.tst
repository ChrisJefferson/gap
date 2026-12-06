#@local g,iso,gens
gap> START_TEST("matrix-action-base-field");
gap> g := SU(2,2);; gens := GeneratorsOfGroup(g);;
gap> iso := NiceMonomorphism(g);;
gap> ForAll(gens, x -> PreImagesRepresentative(iso,Image(iso,x))=x);
true
gap> ForAll(Concatenation([One(g)],gens), x -> x in AsSSortedList(g));
true
gap> STOP_TEST("matrix-action-base-field");
