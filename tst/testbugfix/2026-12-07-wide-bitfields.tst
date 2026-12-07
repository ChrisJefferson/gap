#@local width, value
gap> START_TEST("2026-12-07-wide-bitfields.tst");
gap> width := GAPInfo.BytesPerVariable * 8 - 4;;
gap> value := 2^width - 1;;
gap> BuildBitfields([width], value) = value;
true
gap> BuildBitfields([width-1, 1], QuoInt(value, 2), 1) = value;
true
gap> STOP_TEST("2026-12-07-wide-bitfields.tst");
