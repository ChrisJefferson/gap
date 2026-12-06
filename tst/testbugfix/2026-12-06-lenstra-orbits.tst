#@local h,s,rows,v
gap> START_TEST("lenstra-orbits");
gap> h:=[1,11];; s:=PrimeResidues(40);;
gap> rows:=LenstraBase(40,h,s,1);; v:=List(rows,r->Sum(r,i->E(40)^i));;
gap> [Length(v),RankMat(List(v,x->CoeffsCyc(x,40))),ForAll(v,x->GaloisCyc(x,11)=x)];
[ 8, 8, true ]
gap> STOP_TEST("lenstra-orbits");
