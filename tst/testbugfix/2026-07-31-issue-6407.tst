# Regression test for https://github.com/gap-system/gap/issues/6407
# `FittingSubgroup' used to leave a central series pcgs on `H' with a
# non-elementary factor. `AutomorphismGroup' could turn that pcgs into
# the special pcgs, without being able to correct its stale series indices.
# `ElementaryAbelianSeries' then returned a series with a non-elementary
# abelian factor, and `ElementaryAbelianSeriesLargeSteps' looped forever.
gap> H := Group([(1,2)(3,4)(5,8,7,6)(9,12)(10,11),
>                (1,4,3,2)(5,7),
>                (2,4)(5,6,7,8)(9,10,11,12)]);;
gap> StabChain(H, [1, 5, 9]);;
gap> FittingSubgroup(H);;
gap> AutomorphismGroup(H);;
gap> e := ElementaryAbelianSeries(H);;
gap> ForAll([1..Length(e)-1],
>           i -> HasElementaryAbelianFactorGroup(e[i], e[i+1]));
true
gap> e := ElementaryAbelianSeriesLargeSteps(H);;
gap> e[1]=H and IsTrivial(Last(e)) and ForAll([1..Length(e)-1],
>      i -> IsNormal(H,e[i+1]) and IsSubset(e[i],e[i+1])
>           and Size(e[i])>Size(e[i+1]) and HasElementaryAbelianFactorGroup(e[i],e[i+1]));
true
