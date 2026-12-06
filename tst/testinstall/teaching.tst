#@local H, G

gap> START_TEST( "teaching.tst" );

#
gap> H:= CyclicGroup( infinity );;  G:= CyclicGroup( 2 );;
gap> AllHomomorphisms( H, G );  # test for 'H' that does not know to be infinite
Error, the first argument must be a finite group

#
gap> H:= CyclicGroup( infinity );;  G:= CyclicGroup( 2 );;
gap> IsFinite( H );
false
gap> AllHomomorphisms( H, G );  # test for 'H' that knows to be infinite
Error, the first argument must be a finite group

#
gap> ShowAdditionTable([0..2], 3);
+ | 0 1 2
--+------
0 | 0 1 2
1 | 1 2 0
2 | 2 0 1


#
gap> STOP_TEST( "teaching.tst" );
