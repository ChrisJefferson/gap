#@local op,family
gap> START_TEST("random-method-families");
gap> op:=NewOperation("RandomMethodFamilies",[IsObject]);;
gap> InstallMethod(op,[IsObject],x->"fallback");
gap> family:={rs,f}->rs=FamilyObj(GlobalMersenneTwister) and f=FamilyObj(1);;
gap> InstallOtherMethodWithRandomSource(op,"for a random source and a cyclotomic",
>      family,[IsRandomSource,IsObject],1,{rs,x}->x);
gap> [op(4),op("abc"),op(GlobalMersenneTwister,3/2)];
[ 4, "fallback", 3/2 ]
gap> STOP_TEST("random-method-families");
