#@local maps
gap> START_TEST("element-orders-partial-power-maps.tst");
gap> maps:=[];; maps[2]:=[1,3,5,2,4];; maps[5]:=[1,1,[1,2],[1,2],[1,2]];;
gap> ElementOrdersPowerMap(maps);
[ 1, 5, 5, 5, 5 ]
gap> Unbind(maps[5]);; List(ElementOrdersPowerMap(maps),IsUnknown);
[ false, true, true, true, true ]
gap> STOP_TEST("element-orders-partial-power-maps.tst");
