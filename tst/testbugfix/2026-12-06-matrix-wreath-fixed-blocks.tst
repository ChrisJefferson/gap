#@local a,w,g
gap> START_TEST("matrix-wreath-fixed-blocks");
gap> a := GL(1,3);; w := WreathProduct(a, Group((2,4)));;
gap> g := Group(GeneratorsOfGroup(w));;
gap> [Size(w), Size(g)];
[ 32, 32 ]
gap> ForAll([1..4], i -> Image(Embedding(w,i),a.1) in g);
true
gap> STOP_TEST("matrix-wreath-fixed-blocks");
