This file describes changes in the SimplicialSurfaces package.

## Unreleased

- Add `AdjacencyMatrixOfEdgeGraph`, the adjacency matrix of the edge graph of
  a complex
- Add `AdjacencyMatrixBooleanOfEdgeGraph`, the same matrix as a list of boolean
  lists for quick adjacency tests
- Add `IsThreeWaistFree` for triangular complexes, which is computed from the
  adjacency matrix of the edge graph if every edge is inner and the complex is
  vertex-faithful
- `AllThreeWaistsOfComplex` is much faster: it finds the 3-waists from the
  adjacency matrix of the edge graph instead of checking all triples of inner
  edges
- Add simplicial complexes: `IsSimplicialComplex`,
  `SimplicialComplexByDownwardIncidence`, `SimplicialComplexByUpwardIncidence`,
  `SimplicialComplexByVerticesInFaces` (with `NC` variants) and
  `PureSimplicialComplex` (#373)
- Add `IsNotTwisted` and `IsFacePure`; `IsPolygonalComplex` is now a synonym
  for `IsTwistedPolygonalComplex and IsNotTwisted` (#373)
- Add `IsolatedVertices`, `IsolatedEdges`, `IsIsolatedVertex` and
  `IsIsolatedEdge` (#373)
- Change the `...ByDownwardIncidence`, `...ByUpwardIncidence` and
  `...ByVerticesInFaces` constructors: they no longer take explicit lists of
  vertices, edges and faces; complex constructors instead accept optional
  isolated vertices (and isolated edges) (#373)
- Fix `CommonCover` for surfaces with boundary; the `Description` of the
  record returned by `SixFoldCover` now says that faces are given by edges
- Fix `AllWildColouredSurfaces` and `AllTameColouredSurfaces` for colour
  involutions: the vertices of the constructed surfaces could not be computed,
  boundary edges were given a local symmetry, and trivial involutions (the
  one-face) caused an error
- Fix `ColourInvolutions` for isosceles-coloured surfaces with a boundary
  base edge: the involution of the subdivision edges was `fail`; it now
  agrees with `WildColouredSurfaceOfIsoscelesColouredSurface`
- `SixFoldCover` now works for surfaces with boundary: boundary edges lift
  to boundary edges
- `CommonCover`: an edge of the cover is a boundary edge if one of the
  underlying edges is; the local symmetry of a boundary edge is ignored and
  may be 0
- Fix `IsIsomorphic` ignoring isolated vertices (#386), and include isolated
  vertices in the `String` of a polygonal complex (#387)
- `TypeOfCounter` now returns the counter name instead of printing it; fix the
  misspelt name of `CounterOfButterflies` in counter output (#384)
- Fix `AllTwoWaistsOfComplex` returning pairs of edges that are not inner or
  that lie in a common face; it now agrees with the definition of a 2-waist
  and with `IsWaist`
- Speed up `EdgeAnomalyClasses`, `FaceAnomalyClasses` and hence
  `IsAnomalyFree`/`IsVertexFaithful` on large complexes: the anomaly classes
  are now found by sorting instead of pairwise comparison
- Fix `ButterflyInsertion` failing with an error when the middle vertex of
  the path is a boundary vertex and an inner edge of the path ends in a
  boundary vertex, or both edges are inner (#394)
- Fix the unit test helper `SIMPLICIAL_TestAssert` breaking on GAP 4.16;
  a failing assertion now reports its file and line and the tests continue
- `IsIsoscelesColouredSurface` now requires an edge two-colouring, as
  documented; it was true for wild-coloured surfaces, for which
  `ColourInvolutions` then gave an error

## 0.8 (2026-05-15)

- Add `ButterflyDeletion` and `ButterflyDeletionNC` for simplicial surfaces
  (#335)
- Add `EdgeInsertion`, `EdgeReduction` and `NewGraphsForEdgeInsertion` (with
  `NC` variants) for digraphs (#328)
- Add an optional `checkOrientation` argument to `UmbrellaDescriptorOfSurface`
  and `UmbrellaTipDescriptorOfSurface` to compute oriented descriptors (#345)
- Add `FaceListOfSimplexRing`, `FaceListOfSimplexString` (#341) and
  `AllSimplicialSurfacesByFacesOfEdges`
- Change the required AttributeScheduler version to >= 0.1
- Reorder the manual, add a bibliography and use consistent definitions of
  star and link (#337, #340, #357)

## 0.7 (2025-04-11)

- Require GAP >= 4.12 (#275) and the Digraphs package (#265); GRAPE is no
  longer required (#315)
- Remove the JavaScript animation code, including `DrawSurfaceToJavaScript`;
  use the GAPic package instead (#318)
- Rename `IsConnected`, `IsStronglyConnected` and `IsOrientable` to
  `IsConnectedSurface`/`IsConnectedComplex` etc., and add `IsClosedComplex`
  (#307)
- Replace `VertexCounter`, `EdgeCounter`, `FaceCounter` and
  `VertexCounterByAngle` by counter objects `CounterOfVertices`,
  `CounterOfEdges`, `CounterOfFaces` and `CounterOfVerticesByAngle`; add
  `CounterOfButterflies`, `CounterOfUmbrellas` and `CounterOfThreeFaces`
  (#177, #221, #304)
- Add butterfly insertion: `ButterflyInsertion`,
  `AllSimplicialSurfacesByEssentialButterflyInsertion`,
  `ButterflyFaithfulMonomorphismIntoSimplicialSurface` and
  `AllButterflyFaithfulMonomorphismsIntoSimplicialSurface` (#263, #284)
- Add face graph functions: `DrawFacegraphToTikz`, `DrawConvexFacegraphToTikz`,
  `AllSimplicialSurfacesOfDigraph`, `ReembeddingsOfDigraph` and
  `ReembeddingsOfSimplicialSphere`; add `DrawComplexToSVG` (#172, #178, #262,
  #301, #303)
- Add umbrella descriptor functions: `NormedUmbrellaDescriptor`,
  `UmbrellaTipDescriptorOfSurface`, `DegreeSequenceOfUmbrellaDescriptor` and
  `AllUmbrellaDescriptorsOfDegreeSequence` (#204, #240)
- Add `EdgeTurn`, `TurnableEdges`, `TetrahedralExtension`,
  `TetrahedralReduction`, `JoinFaces`, `JoinBoundary`, `Star`, `Link`,
  `FaceTwoColouring`, waist functions such as `AllWaistsOfComplex`,
  `AllToriOfSimplicialSphere`, `SimplicialSurfaceByDressGroup`,
  `AdmissibleRelationsOfSurface`, simplex rings and strings, and more (#142,
  #146, #176, #179, #182, #185, #214, #219, #228, #242, #310)
- Speed up `IsIsomorphic` (#254, #292)
- Fix `CanonicalRepresentativeOfPolygonalSurface` (#287),
  `ConcatenationOfPaths` (#272) and the automorphism group action on edges
  and faces

## 0.6 (2021-09-23)

- Add twisted polygonal complexes, described by chambers and their
  adjacencies, e.g. `TwistedPolygonalComplexByChamberRelations` (#119)
- Add isosceles coloured surfaces: `AllIsoscelesColouredSurfaces`,
  `IsIsoscelesColouredSurface` and
  `WildColouredSurfaceOfIsoscelesColouredSurface` (#118)
- Add `DrawSurfaceToJavaScript` for interactive 3D drawings, with control over
  colours, transparency and visibility of elements (#113, #116)
- Add `UmbrellaDescriptorOfSurface` and `SimplicialSurfaceByUmbrellaDescriptor`
  (#120)
- Add `ConcatenationOfPaths`, `ShiftCyclicPath`, `JoinBoundariesNC`,
  `CommonEdgesOfFaces` and similar incidence functions, and let `JoinEdges`
  accept a list (#124, #128, #130, #133)
- Require GAP >= 4.11 (#122)

## 0.5 (2019-12-02)

## 0.1 (2017-07-07)

## 0.0.1 (2016-11-15)
