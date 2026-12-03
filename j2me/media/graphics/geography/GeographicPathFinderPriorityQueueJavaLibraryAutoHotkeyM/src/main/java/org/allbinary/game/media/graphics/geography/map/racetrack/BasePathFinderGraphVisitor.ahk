; Generated Code Do Not Modify
; package org.allbinary.game.media.graphics.geography.map.racetrack

class BasePathFinderGraphVisitor extends PathFinderGraphVisitorBase {
    f_geographicMapInterface := JNull
    f_edgeMinimum := 0
    f_minPathWeight := 0
    f_maxPathWeight := 0

    initFields_BasePathFinderGraphVisitor() {
    }
    jinit_BasePathFinderGraphVisitor_4(l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight) {
        this.jinit_PathFinderGraphVisitorBase_0()
        this.initFields_BasePathFinderGraphVisitor()
        this.f_geographicMapInterface := l_geographicMapInterface
        this.f_edgeMinimum := l_edgeMinimum
        this.f_minPathWeight := l_minPathWeight
        this.f_maxPathWeight := l_maxPathWeight
        return this
    }
    visit_3_Any_BasicArrayList_BasicArrayList(l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList) {
    }
    fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList) {
        l_startPathFindingNode := JNull
        l_index := JR.i32(l_startPathFindingNodeList.size_0() - 1)
        jforN68986 := true
        while ((jforN68986 ? (jforN68986 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_startPathFindingNode := l_startPathFindingNodeList.get_1(l_index)
            l_pathList.remove_1(l_startPathFindingNode.f_geographicMapCellPosition)
            l_pathList.addAt_2(0, l_startPathFindingNode.f_geographicMapCellPosition)
        }
    }
    isValid_1_Any(l_graphPath) {
        return false
    }
    getInvalidReason_1_Any(l_graphPath) {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(a1, a2, a3) {
        return JR.superCall(PathFinderGraphVisitorBase, this, "visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList", "visit_3", a1, a2, a3)
    }
    visit_3(a1, a2, a3) {
        if (JR.isA(a1, "SimpleWeightedGraph") && JR.isA(a2, "BasicArrayList") && JR.isA(a3, "BasicArrayList"))
            return this.visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(a1, a2, a3)
        if (JR.isA(a2, "BasicArrayList") && JR.isA(a3, "BasicArrayList"))
            return this.visit_3_Any_BasicArrayList_BasicArrayList(a1, a2, a3)
        return this.visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(a1, a2, a3)
    }
    isValid_1_GraphPath(a1) {
        return JR.superCall(PathFinderGraphVisitorBase, this, "isValid_1_GraphPath", "isValid_1", a1)
    }
    isValid_1(a1) {
        if (JR.isA(a1, "GraphPath"))
            return this.isValid_1_GraphPath(a1)
        return this.isValid_1_Any(a1)
    }
    getInvalidReason_1_GraphPath(a1) {
        return JR.superCall(PathFinderGraphVisitorBase, this, "getInvalidReason_1_GraphPath", "getInvalidReason_1", a1)
    }
    getInvalidReason_1(a1) {
        if (JR.isA(a1, "GraphPath"))
            return this.getInvalidReason_1_GraphPath(a1)
        return this.getInvalidReason_1_Any(a1)
    }
}


