

# This is the document that manages all other tests


BindGlobal( "SIMPLICIAL_TestAll", function()
    __SIMPLICIAL_TestFailure := false;

    # Polygonal complex
    __SIMPLICIAL_Test_ConnectionLabelStarOfStar();
    __SIMPLICIAL_Test_InvertIncidence();
    __SIMPLICIAL_Test_TransitiveIncidence();
    __SIMPLICIAL_Test_PerimeterInferences();
    __SIMPLICIAL_Test_UmbrellaSwitch();
    __SIMPLICIAL_Test_UmbrellaImplications();
    __SIMPLICIAL_Test_ConnectivityImplications();
    __SIMPLICIAL_Test_OrientabilityImplications();

    __SIMPLICIAL_Test_Properties();
    __SIMPLICIAL_Test_PolygonalHierarchy();
    __SIMPLICIAL_Test_SplitEdge();
    __SIMPLICIAL_Test_JoinEdges();
    __SIMPLICIAL_Test_SplitVertex();
    __SIMPLICIAL_Test_JoinVertices();
    __SIMPLICIAL_Test_JoinFaces();
    __SIMPLICIAL_Test_JoinVertexEdgePaths();
    __SIMPLICIAL_Test_SplitVertexEdgePath();
    __SIMPLICIAL_Test_SplitEdgePath();
    __SIMPLICIAL_Test_ButterflyInsertion();
    __SIMPLICIAL_Test_IsolatedConnectedComponents();
    __SIMPLICIAL_Test_Smaller();
    __SIMPLICIAL_Test_Connectivity();
    __SIMPLICIAL_Test_AdjacencyMatrixOfEdgeGraph();
    __SIMPLICIAL_Test_AdjacencyMatrixBooleanOfEdgeGraph();
    __SIMPLICIAL_Test_IsThreeWaistFree();

    __SIMPLICIAL_Test_UmbrellaDescriptor();

    # VEF-complex
    __SIMPLICIAL_Test_VEF_SpecialisedIncidence();

    # Wild-coloured surfaces
    __SIMPLICIAL_Test_WildColouredByInvolutions();
    __SIMPLICIAL_Test_CoversWithBoundary();
    __SIMPLICIAL_Test_IsoscelesColourInvolutions();
    __SIMPLICIAL_Test_IsoscelesNeedsTwoColours();

    # Edge coloured polygonal complex
    __SIMPLICIAL_Test_EdgeColours();

    # Polygonal morphisms
    __SIMPLICIAL_Test_SourceRange();

    # Graphs
    if IsPackageMarkedForLoading( "GRAPE", ">=0" ) then
        __SIMPLICIAL_Test_IncidenceGraphDigraphs();
    fi;
    __SIMPLICIAL_Test_EdgeGraphDigraphs();
    __SIMPLICIAL_Test_FaceGraphDigraphs();
    
    if IsPackageMarkedForLoading( "Grape", ">=4.8.2" ) then
        __SIMPLICIAL_Test_IncidenceGraphGrape();
        __SIMPLICIAL_Test_EdgeGraphGrape();
    fi;
    if IsPackageMarkedForLoading("NautyTracesInterface", ">=0.2") then
        __SIMPLICIAL_Test_IncidenceGraphNauty();
        __SIMPLICIAL_Test_EdgeGraphNauty();
        __SIMPLICIAL_Test_FaceGraphNauty();
        __SIMPLICIAL_Test_Automorphism();
        __SIMPLICIAL_Test_Canonical();
        __SIMPLICIAL_Test_AllSimplicialSurfacesByEssentialButterflyInsertion();
        __SIMPLICIAL_Test_AdmissibleRelations();
        __SIMPLICIAL_Test_AllTori();
    fi;
    
    if IsPackageMarkedForLoading( "Digraphs", ">=1.9.0" ) then
        __SIMPLICIAL_Test_AllSimplicialSurfacesOfDigraph();
    fi;
    if IsPackageMarkedForLoading( "Digraphs", ">=1.10.0" ) then
        __SIMPLICIAL_Test_ReembeddingsOfDigraph();
    fi;

    __SIMPLICIAL_Test_FaceTwoColouring();

    __SIMPLICIAL_Test_EdgeInsertion();
    __SIMPLICIAL_Test_EdgeReduction();
    __SIMPLICIAL_Test_NewGraphsForEdgeInsertion();

    __SIMPLICIAL_Test_ButterflyDeletion();

    __SIMPLICIAL_Test_SimplicialComplex();
    __SIMPLICIAL_Test_Extraction_SimplicialComplex();

    # Waists
    __SIMPLICIAL_Test_AllTwoWaistsOfComplex();
    __SIMPLICIAL_Test_ClosedVertexEdgePathsOfLengthTwo();

    # Coloured surfaces from involutions
    __SIMPLICIAL_Test_ColouredSurfacesFromInvolutions();

    if __SIMPLICIAL_TestFailure then
        QUIT_GAP(1);
    fi;
end);

