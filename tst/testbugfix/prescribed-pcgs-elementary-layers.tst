#@local g,p
gap> START_TEST("prescribed-pcgs-elementary-layers");
gap> g:=Group((2,3)(4,5,7,9)(6,11,10,8),(4,6,7,10)(5,8,9,11),
>             (4,7)(5,9)(6,10)(8,11),(1,2,3));;
gap> p:=PcgsElementaryAbelianSeries([g,TrivialSubgroup(g)]);;
gap> List(EANormalSeriesByPcgs(p),Size)=List(IndicesEANormalSteps(p),
>         i->Product(RelativeOrders(p){[i..Length(p)]}));
true
gap> STOP_TEST("prescribed-pcgs-elementary-layers");
