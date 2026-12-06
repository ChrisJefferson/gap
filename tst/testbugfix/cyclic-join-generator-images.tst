#@local f,a,b,p,values,pre
gap> START_TEST("cyclic-join-generator-images.tst");
gap> f := FreeGroup("a","b");; a := f.1;; b := f.2;;
gap> p := PresentationFpGroup(f/[a^2,b^3,Comm(a,b)],0);;
gap> TzInitGeneratorImages(p);; TzSubstituteCyclicJoins(p);;
gap> values := [(1,2),(3,4,5)];;
gap> pre := List(TzPreImagesNewGens(p),w -> MappedWord(w,OldGeneratorsOfPresentation(p),values));;
gap> List(TzImagesOldGens(p),w -> MappedWord(w,GeneratorsOfPresentation(p),pre)) = values;
true
gap> STOP_TEST("cyclic-join-generator-images.tst");
