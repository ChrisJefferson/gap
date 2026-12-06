#@local g,p,hom,q,tail,x
gap> START_TEST("pcgrp.tst");

# big abelian groups
gap> g:=AbelianGroup(ListWithIdenticalEntries(200,3));;
gap> p:=Pcgs(g);;
gap> hom:=GroupHomomorphismByImages(g,g,p,Reversed(p));;
gap> Inverse(hom);;
gap> p mod InducedPcgsByPcSequence(p,p{[1..100]});;

# Keep the generator immediately before the tail in each packed word size.
gap> for q in [3,257,65537] do
>      p:=Pcgs(AbelianGroup([q,2]));;
>      tail:=InducedPcgsByPcSequence(p,[p[2]]);;
>      if CanonicalPcElement(tail,p[1]*p[2]) <> p[1] then Error(q); fi;
>    od;

# Composite relative orders
gap> for x in [CyclicGroup(4).1,(1,2,3,4)] do
>      p:=PcgsByPcSequence(FamilyObj(x),[x]);;
>      Assert(0, RelativeOrders(p)=[4] and ExponentsOfPcElement(p,x^3)=[3]);
>    od;

# One cyclic factor of order four
gap> x:=CyclicGroup(IsFpGroup,4).1;;
gap> p:=PcgsByPcSequence(FamilyObj(x),[x]);;
gap> IsPcgsElementaryAbelianSeries(p);
false

# Chief and central series predicates
gap> p:=Pcgs(CyclicGroup(4));;
gap> [IsPcgsChiefSeries(p),IsPcgsCentralSeries(p),IsPcgsPCentralSeriesPGroup(p)];
[ true, true, true ]
gap> p:=Pcgs(CyclicGroup(6));;
gap> [IsPcgsCentralSeries(p),IsPcgsPCentralSeriesPGroup(p)];
[ true, false ]

# Chief series of elementary abelian groups
gap> p:=SpecialPcgs(ElementaryAbelianGroup(4));;
gap> List(ChiefNormalSeriesByPcgs(p),Size);
[ 4, 2, 1 ]
gap> p:=SpecialPcgs(ElementaryAbelianGroup(8));;
gap> p:=BoundedRefinementEANormalSeries(p,LGFirst(p),4)[1];;
gap> List(ChiefNormalSeriesByPcgs(p),Size);
[ 8, 4, 2, 1 ]

# Chief series of the trivial group
gap> g:=CyclicGroup(1);;
gap> List(ChiefNormalSeriesByPcgs(PcgsChiefSeries(g)),Size);
[ 1 ]

# Central series of the trivial group
gap> g:=CyclicGroup(1);;
gap> List(CentralNormalSeriesByPcgs(PcgsCentralSeries(g)),Size);
[ 1 ]
gap> p:=SpecialPcgs(Image(IsomorphismSpecialPcGroup(g)));;
gap> List(PCentralNormalSeriesByPcgsPGroup(p),Size);
[ 1 ]

# The central elementary abelian series refines the lower central series.
gap> g:=CyclicGroup(IsPermGroup,4);;
gap> List(LowerCentralSeriesOfGroup(g),Size);
[ 4, 1 ]
gap> List(CentralNormalSeriesByPcgs(PcgsCentralSeries(g)),Size);
[ 4, 2, 1 ]

#############################################################################
gap> STOP_TEST("pcgrp.tst");
