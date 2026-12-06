#@local test
gap> START_TEST("check-digit-coefficients");
gap> test:=CheckDigitTestFunction(3,6,[1,1,2]);;
gap> [test("202"),test("205"),test("201")];
Checksum test satisfied
Checksum test satisfied
Checksum test failed
[ true, true, false ]
gap> STOP_TEST("check-digit-coefficients");
