#@local v,w,t
gap> START_TEST("tensor-size");
gap> v:=GF(3)^2;; w:=GF(3)^3;; Size(v);; Size(w);;
gap> t:=TensorProduct(v,w);; [Dimension(t), Size(t)];
[ 6, 729 ]
gap> STOP_TEST("tensor-size");
