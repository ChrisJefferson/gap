gap> START_TEST("large-memory-amount");
gap> List([7,8,9], n -> StringOfMemoryAmount(1024^n));
[ "1.00ZB", "1.00YB", "1024YB" ]
gap> STOP_TEST("large-memory-amount");
