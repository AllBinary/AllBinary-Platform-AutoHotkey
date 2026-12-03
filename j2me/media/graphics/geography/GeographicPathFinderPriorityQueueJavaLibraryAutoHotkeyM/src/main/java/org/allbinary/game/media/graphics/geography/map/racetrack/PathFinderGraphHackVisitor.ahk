; Generated Code Do Not Modify
; package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFinderGraphHackVisitor extends BasePathFinderGraphVisitor {

    initFields_PathFinderGraphHackVisitor() {
    }
    jinit_PathFinderGraphHackVisitor_4(l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight) {
        this.jinit_BasePathFinderGraphVisitor_4(l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight)
        this.initFields_PathFinderGraphHackVisitor()
        return this
    }
    visit_3_Any_BasicArrayList_BasicArrayList(l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList) {
        this.fixStart_2(l_graph, l_startPathFindingNodeList)
        this.fixEnd_2(l_graph, l_endPathFindingNodeList)
        this.fixOverPassEdges_1(l_graph)
    }
    fixStart_2(l_graph, l_startPathFindingNodeList) {
    }
    fixEnd_2(l_graph, l_endPathFindingNodeList) {
    }
    fixOverPassEdges_1(l_graph) {
    }
    fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList) {
    }
    removeOverPassEdges_1(l_pathList) {
    }
    isValid_1_Any(l_graphPath) {
        return false
    }
    visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(a1, a2, a3) {
        return JR.superCall(BasePathFinderGraphVisitor, this, "visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList", "visit_3", a1, a2, a3)
    }
    visit_3(a1, a2, a3) {
        if (JR.isA(a1, "SimpleWeightedGraph") && JR.isA(a2, "BasicArrayList") && JR.isA(a3, "BasicArrayList"))
            return this.visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(a1, a2, a3)
        if (JR.isA(a2, "BasicArrayList") && JR.isA(a3, "BasicArrayList"))
            return this.visit_3_Any_BasicArrayList_BasicArrayList(a1, a2, a3)
        return this.visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(a1, a2, a3)
    }
    isValid_1_GraphPath(a1) {
        return JR.superCall(BasePathFinderGraphVisitor, this, "isValid_1_GraphPath", "isValid_1", a1)
    }
    isValid_1(a1) {
        if (JR.isA(a1, "GraphPath"))
            return this.isValid_1_GraphPath(a1)
        return this.isValid_1_Any(a1)
    }
}


