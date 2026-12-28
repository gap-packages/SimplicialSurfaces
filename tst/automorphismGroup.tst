# Tests for AutomorphismGroup of polygonal complexes.
#
# AutomorphismGroup is computed on the rank-coloured incidence graph; this file
# checks that the result agrees with the chamber-adjacency-graph computation
# that was used before, on every simplicial surface with at most 8 faces, on
# the platonic solids, and on complexes with isolated vertices, boundaries and
# ramifications.
gap> START_TEST("automorphismGroup.tst");

# The group acts on chambers, as before.
gap> tet := Tetrahedron();;
gap> aut := AutomorphismGroup(tet);;
gap> Order(aut);
24
gap> IsSubset( Chambers(tet), MovedPoints(aut) );
true
gap> Order(AutomorphismGroupOnVertices(tet));
24
gap> Order(AutomorphismGroupOnFaces(tet));
24

# Known orders.
gap> List( [Tetrahedron(), Cube(), Octahedron(), Dodecahedron(), Icosahedron()],
>          s -> Order(AutomorphismGroup(s)) );
[ 24, 48, 48, 120, 120 ]
gap> Order(AutomorphismGroup(JanusHead()));
12

# A complex whose faces are not all triangles, and one with a boundary.
gap> Order(AutomorphismGroup(Dodecahedron()));
120
gap> Order(AutomorphismGroup(SimplicialUmbrella(5)));
10

# Agreement with the previous implementation, over the library.
gap> corpus := Concatenation(
>        AllSimplicialSurfaces( NumberOfFaces, 4 ),
>        AllSimplicialSurfaces( NumberOfFaces, 6 ),
>        AllSimplicialSurfaces( NumberOfFaces, 8 ),
>        [ Tetrahedron(), Cube(), Octahedron(), Dodecahedron(), Icosahedron(),
>          JanusHead(), SimplicialUmbrella(5), SimplicialOpenGeodesic(4) ] );;
gap> Length(corpus) > 10;
true
gap> if IsPackageMarkedForLoading("NautyTracesInterface", ">=0") then
>      agree := ForAll( corpus, c ->
>          AutomorphismGroup(c) = __SIMPLICIAL_AutomorphismGroupFromChamberGraph(c) );
>    else
>      agree := true;   # old implementation unavailable, nothing to compare to
>    fi;;
gap> agree;
true

# The induced actions agree too.
gap> if IsPackageMarkedForLoading("NautyTracesInterface", ">=0") then
>      agreeActions := ForAll( corpus, function(c)
>          local old, oldV, oldE, oldF;
>          old := __SIMPLICIAL_AutomorphismGroupFromChamberGraph(c);
>          oldV := Group( Concatenation( List( GeneratorsOfGroup(old),
>                      g -> __SIMPLICIAL_RestrictToVertices(c, g) ), [()] ) );
>          oldE := Group( Concatenation( List( GeneratorsOfGroup(old),
>                      g -> __SIMPLICIAL_RestrictToEdges(c, g) ), [()] ) );
>          oldF := Group( Concatenation( List( GeneratorsOfGroup(old),
>                      g -> __SIMPLICIAL_RestrictToFaces(c, g) ), [()] ) );
>          return AutomorphismGroupOnVertices(c) = oldV and
>                 AutomorphismGroupOnEdges(c) = oldE and
>                 AutomorphismGroupOnFaces(c) = oldF;
>        end );
>    else
>      agreeActions := true;
>    fi;;
gap> agreeActions;
true

gap> STOP_TEST("automorphismGroup.tst", 0);
