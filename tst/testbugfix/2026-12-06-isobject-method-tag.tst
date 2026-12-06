#@local op
gap> START_TEST("isobject-method-tag");
gap> op:=NewTagBasedOperation("testIsObjectMethodTag",[IsObject]);;
gap> InstallTagBasedMethod(op, x->0);;
gap> InstallTagBasedMethod(op, IsObject, x->1);;
gap> [op(IsObject),op(IsInt),op(1)];
[ 1, 0, 0 ]
gap> STOP_TEST("isobject-method-tag");
