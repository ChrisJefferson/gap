#@local h,p
gap> START_TEST("modulo-tail-pcgs-depth.tst");
gap> h := Pcgs(AbelianGroup([2,2,2]));;
gap> p := ModuloTailPcgsByList(h,[h[2]],[3]);;
gap> List([h[2], h[2]*h[3], h[3]], x -> DepthOfPcElement(p,x));
[ 1, 1, 2 ]
gap> STOP_TEST("modulo-tail-pcgs-depth.tst");
