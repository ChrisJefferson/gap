#
gap> START_TEST("straight.tst");

##  IntegratedStraightLineProgram:
##  'prg0' returns an empty list,
##  'prg1' is overwriting and returns an element,
##  'prg2' is non-overwriting and returns an element,
##  'prg3' is overwriting and returns a nonempty list of elements.
##  Test all combinations of these programs.
##
gap> f:= FreeGroup( "x", "y" );;
gap> gens:= GeneratorsOfGroup( f );;
gap> prg0:= StraightLineProgram( [ [] ], 2 );;
gap> ResultOfStraightLineProgram( prg0, gens );
[  ]
gap> prg1:= StraightLineProgram( [ [ [ 1, 2 ], 1 ], [ 1, 2, 2, -1 ] ], 2 );;
gap> ResultOfStraightLineProgram( prg1, gens );
x^4*y^-1
gap> prg2:= StraightLineProgram( [ [ [ 2, 2 ], 3 ], [ 1, 3, 3, 2 ] ], 2 );;
gap> ResultOfStraightLineProgram( prg2, gens );
x^3*y^4
gap> prg3:= StraightLineProgram(
>               [ [ [ 2, 2 ], 2 ], [ [ 1, 1 ], [ 2, 1 ] ] ], 2 );;
gap> ResultOfStraightLineProgram( prg3, gens );
[ x, y^2 ]

##
gap> prg:= IntegratedStraightLineProgram( [ prg0, prg0 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[  ]
gap> prg:= IntegratedStraightLineProgram( [ prg0, prg1 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^4*y^-1 ]
gap> prg:= IntegratedStraightLineProgram( [ prg0, prg2 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^3*y^4 ]
gap> prg:= IntegratedStraightLineProgram( [ prg0, prg3 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x, y^2 ]
gap> prg:= IntegratedStraightLineProgram( [ prg1, prg0 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^4*y^-1 ]
gap> prg:= IntegratedStraightLineProgram( [ prg1, prg1 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^4*y^-1, x^4*y^-1 ]
gap> prg:= IntegratedStraightLineProgram( [ prg1, prg2 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^4*y^-1, x^3*y^4 ]
gap> prg:= IntegratedStraightLineProgram( [ prg1, prg3 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^4*y^-1, x, y^2 ]
gap> prg:= IntegratedStraightLineProgram( [ prg2, prg0 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^3*y^4 ]
gap> prg:= IntegratedStraightLineProgram( [ prg2, prg1 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^3*y^4, x^4*y^-1 ]
gap> prg:= IntegratedStraightLineProgram( [ prg2, prg2 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^3*y^4, x^3*y^4 ]
gap> prg:= IntegratedStraightLineProgram( [ prg2, prg3 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^3*y^4, x, y^2 ]
gap> prg:= IntegratedStraightLineProgram( [ prg3, prg0 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x, y^2 ]
gap> prg:= IntegratedStraightLineProgram( [ prg3, prg1 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x, y^2, x^4*y^-1 ]
gap> prg:= IntegratedStraightLineProgram( [ prg3, prg2 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x, y^2, x^3*y^4 ]
gap> prg:= IntegratedStraightLineProgram( [ prg3, prg3 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x, y^2, x, y^2 ]
gap> prg:= IntegratedStraightLineProgram( [ prg0, prg1, prg2, prg3 ] );;
gap> ResultOfStraightLineProgram( prg, gens );
[ x^4*y^-1, x^3*y^4, x, y^2 ]

##  NewProductOfStraightLinePrograms, NewCompositionOfStraightLinePrograms
##  with a program that overwrites its inputs
gap> over:= StraightLineProgram( [ [ [ 1, 2 ], 1 ], [ [ 1, 1, 2, 1 ], 2 ] ], 2 );;
gap> ResultOfStraightLineProgram( over, gens );
x^2*y
gap> prg:= NewCompositionOfStraightLinePrograms(
>               StraightLineProgram( [ [ 1, 2 ] ], 1 ), over );;
gap> ResultOfStraightLineProgram( prg, gens );
(x^2*y)^2
gap> f4:= FreeGroup( "a", "b", "c", "d" );;
gap> prg:= NewProductOfStraightLinePrograms( over, [ 3, 4 ],
>               StraightLineProgram( [ [ 1, 1 ] ], 2 ), [ 1, 2 ], 4 );;
gap> ResultOfStraightLineProgram( prg, GeneratorsOfGroup( f4 ) );
c^2*d*a

# Intermediate slots include unmodified inputs.
gap> prg:= StraightLineProgram( [ [ 1, 2 ] ], 2 );;
gap> List( [ 1 .. 3 ], i -> ResultOfStraightLineProgram( IntermediateResultOfSLP( prg, i ), gens ) );
[ x, y, x^2 ]

# Restricting a scalar output retains its exponent.
gap> prg:= StraightLineProgram( [ [ 1, 1 ], [ [ 3, -1 ], [ 3, 0 ], [ 3, 2 ] ] ], 2 );;
gap> List( [ 1 .. 3 ], i -> ResultOfStraightLineProgram( RestrictOutputsOfSLP( prg, i ), gens ) );
[ x^-1, <identity ...>, x^2 ]

# Empty output tuples also work in restricted and composed programs.
gap> ResultOfStraightLineProgram( RestrictOutputsOfSLP( prg0, [] ), gens );
[  ]
gap> ResultOfStraightLineProgram( NewCompositionOfStraightLinePrograms( prg0, prg3 ), gens );
[  ]

# Two formal inputs can refer to the same original slot.
gap> over:= StraightLineProgram( [ [ [ 1, 2 ], 1 ], [ 2, 1 ] ], 2 );;
gap> prg:= NewProductOfStraightLinePrograms( over, [ 1, 1 ],
>              StraightLineProgram( [ [ 1, 1 ] ], 1 ), [ 2 ], 2 );;
gap> ResultOfStraightLineProgram( prg, gens );
x*y

# Appends follow the highest assigned slot, even with intervening holes.
gap> prg:= StraightLineProgram( [ [ [ 1, 1 ], 4 ], [ 4, 2 ], [ 5, -1 ] ], 1 );;
gap> ResultOfStraightLineProgram( prg, [gens[1]] );
x^-2
gap> IsInternallyConsistent(StraightLineProgramNC([[[1,1],4],[4,2],[3,-1]],1));
false

#
gap> STOP_TEST( "straight.tst" );
