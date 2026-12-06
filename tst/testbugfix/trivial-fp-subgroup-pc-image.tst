#@local f,g,h,iso
gap> START_TEST("trivial-fp-subgroup-pc-image.tst");
gap> f:=FreeGroup("a");; g:=f/[f.1^3];; h:=TrivialSubgroup(g);;
gap> Size(h);
1
gap> iso:=IsomorphismPcGroup(h);;
gap> IsPcGroup(Range(iso)) and Image(iso,One(h))=One(Range(iso));
true
gap> STOP_TEST("trivial-fp-subgroup-pc-image.tst");
