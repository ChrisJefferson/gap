#@local v,t
gap> START_TEST("empty-basis-candidate");
gap> v:=GF(3)^2;; t:=TrivialSubspace(v);;
gap> List([Basis,SemiEchelonBasis],b->[b(v,[]), Length(b(t,[]))]);
[ [ fail, 0 ], [ fail, 0 ] ]
gap> STOP_TEST("empty-basis-candidate");
