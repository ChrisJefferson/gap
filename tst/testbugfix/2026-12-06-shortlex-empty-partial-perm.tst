#@local e,f
gap> START_TEST("shortlex-empty-partial-perm");
gap> e:=EmptyPartialPerm();; f:=PartialPerm([1],[2]);;
gap> [ShortLexLeqPartialPerm(e,e),ShortLexLeqPartialPerm(e,f),ShortLexLeqPartialPerm(f,e)];
[ false, true, false ]
gap> STOP_TEST("shortlex-empty-partial-perm");
