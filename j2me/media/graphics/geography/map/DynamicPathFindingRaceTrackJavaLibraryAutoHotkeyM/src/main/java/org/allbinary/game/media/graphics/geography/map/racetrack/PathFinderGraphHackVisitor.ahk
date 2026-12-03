; Generated Code Do Not Modify
; package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFinderGraphHackVisitor extends BasePathFinderGraphVisitor {
    f_logUtil := JNull

    initFields_PathFinderGraphHackVisitor() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PathFinderGraphHackVisitor_4(l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight) {
        this.jinit_BasePathFinderGraphVisitor_4(l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight)
        this.initFields_PathFinderGraphHackVisitor()
        return this
    }
    visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList) {
        this.fixStart_2(l_graph, l_startPathFindingNodeList)
        this.fixEnd_2(l_graph, l_endPathFindingNodeList)
        this.fixOverPassEdges_1(l_graph)
    }
    fixStart_2(l_graph, l_startPathFindingNodeList) {
        l_geographicMapCellPositionFactory := this.f_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_tiledLayer := this.f_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_index := JR.i32(l_startPathFindingNodeList.size_0() - 1)
        jforN71739 := true
        while ((jforN71739 ? (jforN71739 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_startPathFindingNode := l_startPathFindingNodeList.get_1(l_index)
            l_geographicMapCellPosition := l_startPathFindingNode.f_geographicMapCellPosition
            l_column := l_geographicMapCellPosition.getColumn_0()
            l_row := l_geographicMapCellPosition.getRow_0()
            l_nextRow := JR.i32(l_row + 1)
            if (l_tiledLayer.isOnTileLayer_2(l_column, l_nextRow)) {
                l_geographicMapCellPositionNeighbor := l_geographicMapCellPositionFactory.getAt_2(l_column, l_nextRow)
                l_graph.removeEdge_2(l_geographicMapCellPosition, l_geographicMapCellPositionNeighbor)
            }
        }
    }
    fixEnd_2(l_graph, l_endPathFindingNodeList) {
        l_geographicMapCellPositionFactory := this.f_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_tiledLayer := this.f_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_index := JR.i32(l_endPathFindingNodeList.size_0() - 1)
        jforN72397 := true
        while ((jforN72397 ? (jforN72397 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_endPathFindingNode := l_endPathFindingNodeList.get_1(l_index)
            l_geographicMapCellPosition := l_endPathFindingNode.f_geographicMapCellPosition
            l_graph.addVertex_1(l_geographicMapCellPosition)
            l_column := l_geographicMapCellPosition.getColumn_0()
            l_row := l_geographicMapCellPosition.getRow_0()
            l_nextRow := JR.i32(l_row + 1)
            if (l_tiledLayer.isOnTileLayer_2(l_column, l_nextRow)) {
                l_geographicMapCellPositionNeighbor := l_geographicMapCellPositionFactory.getAt_2(l_column, l_nextRow)
                l_graph.addEdge_2(l_geographicMapCellPosition, l_geographicMapCellPositionNeighbor)
            }
        }
    }
    fixOverPassEdges_1(l_graph) {
        l_geographicMapCellPositionFactory := this.f_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_raceTrackGeographicMap := this.f_geographicMapInterface
        l_CellPositionArray := l_raceTrackGeographicMap.getRaceTrackData_0().getOverPassGeographicMapCellPositionArray_0()
        l_index := JR.i32(l_CellPositionArray.Length - 1)
        jforN73146 := true
        while ((jforN73146 ? (jforN73146 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_overPassGeographicMapCellPosition := l_CellPositionArray[l_index + 1]
            this.f_logUtil.putF_3(((("Fixing Over Pass: " . JR.str(l_overPassGeographicMapCellPosition.getColumn_0())) . ", ") . JR.str(l_overPassGeographicMapCellPosition.getRow_0())), this, "fixOverPassEdges")
            l_underPassGeographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(l_overPassGeographicMapCellPosition.getColumn_0(), l_overPassGeographicMapCellPosition.getRow_0())
            l_rightUnderPassGeographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(JR.i32(l_overPassGeographicMapCellPosition.getColumn_0() + 1), l_overPassGeographicMapCellPosition.getRow_0())
            l_leftUnderPassGeographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(JR.i32(l_overPassGeographicMapCellPosition.getColumn_0() - 1), l_overPassGeographicMapCellPosition.getRow_0())
            l_graph.removeEdge_2(l_underPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition)
            l_graph.removeEdge_2(l_underPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition)
            l_graph.addVertex_1(l_overPassGeographicMapCellPosition)
            l_graph.addEdge_2(l_overPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition)
            l_graph.addEdge_2(l_overPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition)
        }
    }
    fixPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList) {
        l_index := JR.i32(l_startPathFindingNodeList.size_0() - 1)
        jforN73891 := true
        while ((jforN73891 ? (jforN73891 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_endPathFindingNode := l_endPathFindingNodeList.get_1(l_index)
            l_startPathFindingNode := l_startPathFindingNodeList.get_1(l_index)
            if (BasicGeographicMapUtil.getInstance_0().isSameCellPosition_2(l_startPathFindingNode.f_geographicMapCellPosition, l_endPathFindingNode.f_geographicMapCellPosition)) {
                if (l_pathList.remove_1(l_endPathFindingNode.f_geographicMapCellPosition)) {
                    l_pathList.remove_1(l_startPathFindingNode.f_geographicMapCellPosition)
                    l_pathList.addAt_2(0, l_startPathFindingNode.f_geographicMapCellPosition)
                }
            }
        }
        this.removeOverPassEdges_1(l_pathList)
    }
    removeOverPassEdges_1(l_pathList) {
        l_geographicMapCellPositionFactory := this.f_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_raceTrackGeographicMap := this.f_geographicMapInterface
        l_CellPositionArray := l_raceTrackGeographicMap.getRaceTrackData_0().getOverPassGeographicMapCellPositionArray_0()
        l_index := JR.i32(l_CellPositionArray.Length - 1)
        jforN74593 := true
        while ((jforN74593 ? (jforN74593 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_overPassGeographicMapCellPosition := l_CellPositionArray[l_index + 1]
            l_underPassGeographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(l_overPassGeographicMapCellPosition.getColumn_0(), l_overPassGeographicMapCellPosition.getRow_0())
            l_indexOf := l_pathList.indexOf_1(l_overPassGeographicMapCellPosition)
            if ((l_indexOf != JR.i32(-(1)))) {
                l_pathList.set_2(l_indexOf, l_underPassGeographicMapCellPosition)
            }
        }
    }
    isValid_1_GraphPath(l_graphPath) {
        if ((((l_graphPath.getEdgeList_0().size_0() > this.f_edgeMinimum) && (l_graphPath.getWeight_0() < this.f_maxPathWeight)) && (l_graphPath.getWeight_0() > this.f_minPathWeight))) {
            return true
        } else {
            return false
        }
    }
    visit_3_Any_BasicArrayList_BasicArrayList(a1, a2, a3) {
        return JR.superCall(BasePathFinderGraphVisitor, this, "visit_3_Any_BasicArrayList_BasicArrayList", "visit_3", a1, a2, a3)
    }
    visit_3(a1, a2, a3) {
        if (JR.isA(a1, "SimpleWeightedGraph") && JR.isA(a2, "BasicArrayList") && JR.isA(a3, "BasicArrayList"))
            return this.visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(a1, a2, a3)
        if (JR.isA(a2, "BasicArrayList") && JR.isA(a3, "BasicArrayList"))
            return this.visit_3_Any_BasicArrayList_BasicArrayList(a1, a2, a3)
        return this.visit_3_SimpleWeightedGraph_BasicArrayList_BasicArrayList(a1, a2, a3)
    }
    isValid_1_Any(a1) {
        return JR.superCall(BasePathFinderGraphVisitor, this, "isValid_1_Any", "isValid_1", a1)
    }
    isValid_1(a1) {
        if (JR.isA(a1, "GraphPath"))
            return this.isValid_1_GraphPath(a1)
        return this.isValid_1_Any(a1)
    }
}


