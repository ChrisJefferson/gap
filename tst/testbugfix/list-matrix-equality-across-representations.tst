#@local a,b
gap> START_TEST("list-matrix-equality-across-representations.tst");
gap> a:=ImmutableMatrix(GF(2),[[Z(2)]]);; b:=ImmutableMatrix(GF(4),[[Z(2)]]);;
gap> [a=b,b=a,a=ImmutableMatrix(GF(4),[[Z(4)]])];
[ true, true, false ]
gap> STOP_TEST("list-matrix-equality-across-representations.tst");
