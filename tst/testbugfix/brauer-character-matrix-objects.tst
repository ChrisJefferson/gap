#@local f,m
gap> START_TEST("brauer-character-matrix-objects.tst");
gap> f := GF(3);; m := rows -> NewMatrix(IsPlistMatrixRep,f,2,rows*One(f));;
gap> List([m([[1,0],[0,1]]),m([[0,1],[-1,0]]),m([[1,1],[0,1]])],BrauerCharacterValue);
[ 2, 0, fail ]
gap> BrauerCharacterValue(NewMatrix(IsPlistMatrixRep,f,0,[]));
0
gap> STOP_TEST("brauer-character-matrix-objects.tst");
