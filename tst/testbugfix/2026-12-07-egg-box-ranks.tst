#@local ranks
gap> START_TEST("egg-box-ranks");
gap> ranks:=function(s)
>      local str,out,lines;
>      str:=""; out:=OutputTextString(str,true);
>      CALL_WITH_STREAM(out,DisplayEggBoxesOfSemigroup,[s]); CloseStream(out);
>      lines:=Filtered(SplitString(str,"\n"),x->StartsWith(x,"Rank "));
>      return List(lines,x->Int(SplitString(x," ,")[2]));
>    end;;
gap> ranks(Monoid(IdentityTransformation));
[ 0 ]
gap> ranks(Monoid(Transformation([1,1,2])));
[ 3, 2, 1 ]
gap> STOP_TEST("egg-box-ranks");
