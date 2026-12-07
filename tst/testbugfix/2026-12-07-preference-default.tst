gap> START_TEST("preference-default");
gap> DeclareUserPreference(rec(package := "GAPTestPreference", name := ["A","B"],
>        description := ["computed defaults"], default := {} -> [[1],[2]]));;
gap> List(["A","B"], k -> IsMutable(UserPreference("GAPTestPreference", k)));
[ false, false ]
gap> STOP_TEST("preference-default");
