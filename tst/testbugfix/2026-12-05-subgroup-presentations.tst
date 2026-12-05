#@local F,G,a,b,c,f,h,gens,table,words,pres
gap> START_TEST("2026-12-05-subgroup-presentations.tst");

# Rebuilding this automorphism of S4 used a false relator in its inverse.
gap> F := FreeGroup(3);; a := F.1;; b := F.2;; c := F.3;;
gap> G := F/[a^2,b^2,c^2,(a*b)^3,(a*c)^2,(b*c)^3];;
gap> a := G.1;; b := G.2;; c := G.3;;
gap> f := GroupHomomorphismByImages(G, G, [c^-1*b^-1*a^-1,a^-1],
>     [a^-1*b*a^-1*c^-1*b^-1,b^-1*c^-1*b^-1]);;
gap> gens := GeneratorsOfGroup(G);;
gap> h := GroupHomomorphismByImages(G, G, gens, List(gens, g -> Image(f,g)));;
gap> Size(Image(h)) = 24 and IsInjective(h);
true

# Rewriting a coincidence to the empty word used to loop.
gap> F := FreeGroup(2);; a := F.1;; b := F.2;;
gap> table := NEWTC_CosetEnumerator([a,b], [a^2,b^5,a^-1*b*a*b^-4],
>     [a^-1,a^-1*b^-5*a^-1*b^-1], true, []);;
gap> table.index;
1

# Check that a presentation on these generators has only genuine relators.
gap> F := FreeGroup(3);; a := F.1;; b := F.2;; c := F.3;;
gap> G := F/[a^2,b^2,c^2,(a*b)^3,(a*c)^2,(b*c)^3];;
gap> a := G.1;; b := G.2;; c := G.3;;
gap> words := [a^-1,c^-1*b^-1,b^-1*a^-2*b*a^-1*b^-1*a^-1*b*c];;
gap> pres := Range(IsomorphismFpGroupByGenerators(G, words));;
gap> ForAll(RelatorsOfFpGroup(pres),
>     r -> IsOne(MappedWord(r, FreeGeneratorsOfFpGroup(pres), words)));
true

#
gap> STOP_TEST("2026-12-05-subgroup-presentations.tst");
