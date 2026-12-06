#############################################################################
##
##  This file is part of GAP, a system for computational discrete algebra.
##  This file's authors include Heiko Theißen.
##
##  Copyright of GAP belongs to its developers, whose names are too numerous
##  to list here. Please refer to the COPYRIGHT file for details.
##
##  SPDX-License-Identifier: GPL-2.0-or-later
##

#############################################################################
##
#M  Pcgs( <G> ) . . . . . . . . . . . . . . . . . . . . via nice monomorphism
##
AttributeMethodByNiceMonomorphism( Pcgs,
  [ IsGroup ],
    function( G )
    local   nice,  npcgs,  pcgs;

    nice := NiceMonomorphism( G );
    npcgs := Pcgs( NiceObject( G ) );
    if npcgs = fail  then
        return fail;
    fi;
    pcgs := List( npcgs, gen -> PreImagesRepresentativeNC( nice, gen ) );
    pcgs := PcgsByPcSequenceNC( ElementsFamily( FamilyObj( G ) ), pcgs );
    if HasIsPrimeOrdersPcgs( npcgs )  and  IsPrimeOrdersPcgs( npcgs )  then
        SetIsPrimeOrdersPcgs( pcgs, true );
    fi;
    SetNiceMonomorphism( pcgs, nice );
    SetNiceObject      ( pcgs, npcgs );
    SetGroupOfPcgs     ( pcgs, G );
    SetOneOfPcgs(pcgs,One(G));
    SetFilterObj       ( pcgs, IsHandledByNiceMonomorphism );
    return pcgs;
end );

# A solvable factor can have a nonsolvable numerator with no home pcgs.
InstallNiceMonomorphismMethod( ModuloPcgs, [IsGroup, IsGroup], "quotient pcgs",
    IsIdenticalObj, [1],
function(G, N)
    local nice, image, lifts, pcgs;
    if HasHomePcgs(G) or Pcgs(G) <> fail then
        TryNextMethod();
    fi;
    nice := NiceMonomorphism(G);
    image := ModuloPcgs(NiceObject(G), ImagesSet(nice,N));
    if image = fail then return fail; fi;
    lifts := List(image, x -> PreImagesRepresentativeNC(nice,x));
    pcgs := PcgsByPcSequenceCons(IsPcgsDefaultRep,
        IsModuloPcgs and IsHandledByNiceMonomorphism,
        ElementsFamily(FamilyObj(G)), lifts,
        [NiceMonomorphism,nice, NiceObject,image, RelativeOrders,RelativeOrders(image),
         IsPrimeOrdersPcgs,IsPrimeOrdersPcgs(image), IsFiniteOrdersPcgs,IsFiniteOrdersPcgs(image),
         GroupOfPcgs,G, NumeratorOfModuloPcgs,GeneratorsOfGroup(G),
         DenominatorOfModuloPcgs,GeneratorsOfGroup(N)]);
    SetOneOfPcgs(pcgs,One(G));
    return pcgs;
end);

#############################################################################
##
#M  DepthOfPcElement( <pcgs>, <g> [ , <from> ] )  . . . via nice monomorphism
##
AttributeMethodByNiceMonomorphismCollElm( DepthOfPcElement,
        [ IsModuloPcgs, IsMultiplicativeElementWithInverse ] );

AttributeMethodByNiceMonomorphismCollElmOther( DepthOfPcElement,
        [ IsModuloPcgs, IsMultiplicativeElementWithInverse, IsPosInt ] );

#############################################################################
##
#M  LeadingExponentOfPcElement( <pcgs>, <g> ) . . . . . via nice monomorphism
##
AttributeMethodByNiceMonomorphismCollElm( LeadingExponentOfPcElement,
        [ IsModuloPcgs, IsMultiplicativeElementWithInverse ] );

#############################################################################
##
#M  ExponentsOfPcElement( <pcgs>, <g>[, <poss>] ) . . . via nice monomorphism
##
AttributeMethodByNiceMonomorphismCollElm( ExponentsOfPcElement,
        [ IsModuloPcgs, IsMultiplicativeElementWithInverse ] );

AttributeMethodByNiceMonomorphismCollElmOther( ExponentsOfPcElement,
        [ IsModuloPcgs, IsMultiplicativeElementWithInverse,
          IsList and IsCyclotomicCollection ] );

AttributeMethodByNiceMonomorphismCollElmOther( ExponentsOfPcElement,
        [ IsModuloPcgs, IsMultiplicativeElementWithInverse,
          IsList and IsEmpty ],
        { pcgs, g, poss } -> [] );

#############################################################################
##
#M  ExponentOfPcElement( <pcgs>, <g>, <pos> ) . . . . . via nice monomorphism
##
AttributeMethodByNiceMonomorphismCollElmOther( ExponentOfPcElement,
        [ IsModuloPcgs, IsMultiplicativeElementWithInverse, IsPosInt ] );
