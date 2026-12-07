#@local f,p
gap> START_TEST("all-tietze-pairs");
gap> f := FreeGroup("a","b");; p := PresentationFpGroup(f/[Comm(f.1,f.2)],0);;
gap> TzPrintPairs(p,0);
#I  1.  1  occurrence  of  a * b
#I  2.  1  occurrence  of  a * b^-1
#I  3.  1  occurrence  of  a^-1 * b
#I  4.  1  occurrence  of  a^-1 * b^-1
gap> STOP_TEST("all-tietze-pairs");
