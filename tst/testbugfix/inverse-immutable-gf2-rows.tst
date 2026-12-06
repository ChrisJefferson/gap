#@local row
gap> START_TEST("inverse-immutable-gf2-rows.tst");
gap> row := [Zero(GF(2))];; ConvertToVectorRep(row,2);; MakeImmutable(row);;
gap> InverseSameMutability([row]);
fail
gap> STOP_TEST("inverse-immutable-gf2-rows.tst");
