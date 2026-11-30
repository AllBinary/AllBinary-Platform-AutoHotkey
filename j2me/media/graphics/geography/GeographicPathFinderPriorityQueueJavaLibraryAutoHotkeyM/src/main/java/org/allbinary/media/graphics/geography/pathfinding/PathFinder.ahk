; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathFinder extends GeographicPathFinderBase {
    f_logUtil := JNull
    f_basicArrayListUtil := JNull
    f_mathUtil := JNull
    f_openPriorityQueue := JNull
    f_closedSet := JNull
    f_geographicMapInterface := JNull
    f_costArray := JNull

    initFields_PathFinder() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
        this.f_mathUtil := MathUtil.getInstance_0()
        this.f_openPriorityQueue := ABPriorityQueue().jinit_ABPriorityQueue_0()
        this.f_closedSet := ABHashSet().jinit_ABHashSet_0()
        this.f_geographicMapInterface := NullUtil.getInstance_0().f_NULL_OBJECT
        this.f_costArray := PathFindingNodeCost.f_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
    }

    jinit_PathFinder_0() {
        this.jinit_GeographicPathFinderBase_0()
        this.initFields_PathFinder()
        return this
    }
    init_1(l_geographicMapInterface) {
        this.f_geographicMapInterface := l_geographicMapInterface
        l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        this.f_costArray := JR.newArray2(l_tiledLayer.getColumns_0(), l_tiledLayer.getRows_0(), JNull)
        l_basicGeographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_node := JNull
        l_sizeX := this.f_costArray.Length
        l_sizeY := this.f_costArray[1].Length
        l_column := 0
        jforN71821 := true
        while ((jforN71821 ? (jforN71821 := false, true) : (l_column++, true)) && ((l_column < l_sizeX))) {
            l_row := 0
            jforN71829 := true
            while ((jforN71829 ? (jforN71829 := false, true) : (l_row++, true)) && ((l_row < l_sizeY))) {
                l_geographicMapCellType := l_geographicMapInterface.getCellTypeAt_1(l_basicGeographicMapCellPositionFactory.getAt_2(l_column, l_row))
                l_raceTrackGeographicMapCellType := l_geographicMapCellType
                l_node := PathFindingNodeCost().jinit_PathFindingNodeCost_3(NullUtil.getInstance_0().f_NULL_OBJECT, l_basicGeographicMapCellPositionFactory.getAt_2(l_column, l_row), PathFindingNodeCostInfo().jinit_PathFindingNodeCostInfo_2(l_raceTrackGeographicMapCellType.getTravelCost_0(), JR.i32(-(1))))
                this.f_costArray[l_column + 1][l_row + 1] := l_node
            }
        }
    }
    searchTotalPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths) {
        try {
            return this.search_2(l_startPathFindingNodeList.get_1(0), l_endPathFindingNodeList.get_1(0))
        } catch Any as jcaughtN72374e {
            jcaughtN72374 := JR.caught(jcaughtN72374e)
            if (JR.instanceOf(jcaughtN72374, "Exception")) {
                l_e := jcaughtN72374
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "search", l_e)
            return this.f_basicArrayListUtil.getImmutableInstance_0()
            } else {
                throw jcaughtN72374
            }
        }
    }
    searchTotalPathN_4(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState) {
        if ((l_multipassState.f_step == 0)) {
            l_multipassState.f_step++
        } else if ((l_multipassState.f_step == 1)) {
            this.searchStart_3(l_startPathFindingNodeList.get_1(0), l_endPathFindingNodeList.get_1(0), l_multipassState)
        } else if ((l_multipassState.f_step == 2)) {
            return this.searchN_3(l_startPathFindingNodeList.get_1(0), l_endPathFindingNodeList.get_1(0), l_multipassState)
        }
        return this.f_basicArrayListUtil.getImmutableInstance_0()
    }
    search_2(l_startPathFindingNode, l_endPathFindingNode) {
        l_list := this.findPath_2(l_startPathFindingNode.f_geographicMapCellPosition, l_endPathFindingNode.f_geographicMapCellPosition)
        l_pathList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_pathList.add_1(l_list)
        return l_pathList
    }
    searchStart_3(l_startPathFindingNode, l_endPathFindingNode, l_multipassState) {
        this.findPathStart_3(l_startPathFindingNode.f_geographicMapCellPosition, l_endPathFindingNode.f_geographicMapCellPosition, l_multipassState)
    }
    searchN_3(l_startPathFindingNode, l_endPathFindingNode, l_multipassState) {
        l_list := this.findPathEnd_3(l_startPathFindingNode.f_geographicMapCellPosition, l_endPathFindingNode.f_geographicMapCellPosition, l_multipassState)
        if ((l_list == JNull)) {
            return this.f_basicArrayListUtil.getImmutableInstance_0()
        }
        l_pathList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_pathList.add_1(l_list)
        l_multipassState.f_iteration := 0
        l_multipassState.f_step := 0
        return l_pathList
    }
    findPath_2(l_start, l_target) {
        this.f_openPriorityQueue.clear_0()
        this.f_closedSet.clear_0()
        l_discoveryCalculation := 0
        l_node := JNull
        l_targetColumn := l_target.getColumn_0()
        l_targetRow := l_target.getRow_0()
        l_sizeX := this.f_costArray.Length
        l_sizeY := this.f_costArray[1].Length
        l_column := 0
        jforN74391 := true
        while ((jforN74391 ? (jforN74391 := false, true) : (l_column++, true)) && ((l_column < l_sizeX))) {
            l_row := 0
            jforN74399 := true
            while ((jforN74399 ? (jforN74399 := false, true) : (l_row++, true)) && ((l_row < l_sizeY))) {
                l_discoveryCalculation := (this.f_mathUtil.abs_1(JR.i32(l_column - l_targetColumn)) + this.f_mathUtil.abs_1(JR.i32(l_row - l_targetRow)))
                l_node := this.f_costArray[l_column + 1][l_row + 1]
                l_node.f_pathFindingNodeCostInfoP.f_totalCostP := 0
                l_node.f_pathFindingNodeCostInfoP.f_costToEndP := l_discoveryCalculation
            }
        }
        l_startNode := this.f_costArray[l_start.getColumn_0() + 1][l_start.getRow_0() + 1]
        this.f_openPriorityQueue.add_1(l_startNode)
        l_geographicMapInterface := this.f_geographicMapInterface
        l_basicGeographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_allBinaryTiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_targetNode := this.f_costArray[l_target.getColumn_0() + 1][l_target.getRow_0() + 1]
        l_current := JNull
        Loop {
            l_current := this.f_openPriorityQueue.poll_0()
            this.f_closedSet.add_1(l_current)
            if (l_current.equals_1(l_targetNode)) {
                return this.extractPath_2(l_start, l_current)
            }
            l_neighbor := JNull
            l_neighborInfo := JNull
            l_calculatedCost := 0
            l_column := JR.i32(l_current.f_geographicMapCellPosition.getColumn_0() - 1)
            jforN75400 := true
            while ((jforN75400 ? (jforN75400 := false, true) : (l_column++, true)) && ((l_column < JR.i32(l_current.f_geographicMapCellPosition.getColumn_0() + 2)))) {
                l_row := JR.i32(l_current.f_geographicMapCellPosition.getRow_0() - 1)
                jforN75408 := true
                while ((jforN75408 ? (jforN75408 := false, true) : (l_row++, true)) && ((l_row < JR.i32(l_current.f_geographicMapCellPosition.getRow_0() + 2)))) {
                    if ((((((l_column > 0) && (l_row > 0)) && (l_column < l_allBinaryTiledLayer.getColumns_0())) && (l_row < l_allBinaryTiledLayer.getRows_0())) && l_geographicMapInterface.isOnMap_1(l_basicGeographicMapCellPositionFactory.getAt_2(l_column, l_row)))) {
                        l_neighbor := this.f_costArray[l_column + 1][l_row + 1]
                        if (this.f_closedSet.contains_1(l_neighbor)) {
                            continue
                        }
                        l_neighborInfo := l_neighbor.f_pathFindingNodeCostInfoP
                        l_calculatedCost := ((l_neighborInfo.f_costToEndP + l_neighborInfo.f_costFromStartP) + l_current.f_pathFindingNodeCostInfoP.f_totalCostP)
                        if (((l_calculatedCost < l_neighborInfo.f_totalCostP) || (!this.f_openPriorityQueue.contains_1(l_neighbor)))) {
                            l_neighborInfo.f_totalCostP := l_calculatedCost
                            l_neighbor.f_parent := l_current
                            if ((!this.f_openPriorityQueue.contains_1(l_neighbor))) {
                                if (l_geographicMapInterface.isOfFourDirections_2(l_current.f_geographicMapCellPosition, l_neighbor.f_geographicMapCellPosition)) {
                                    this.f_openPriorityQueue.add_1(l_neighbor)
                                }
                            }
                        }
                    }
                }
            }
        } Until !((!this.f_openPriorityQueue.isEmpty_0()))
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    findPathStart_3(l_start, l_target, l_multipassState) {
        this.f_openPriorityQueue.clear_0()
        this.f_closedSet.clear_0()
        l_discoveryCalculation := 0
        l_node := JNull
        l_targetColumn := l_target.getColumn_0()
        l_targetRow := l_target.getRow_0()
        l_sizeX := this.f_costArray.Length
        l_sizeY := this.f_costArray[1].Length
        l_column := 0
        jforN76767 := true
        while ((jforN76767 ? (jforN76767 := false, true) : (l_column++, true)) && ((l_column < l_sizeX))) {
            l_row := 0
            jforN76775 := true
            while ((jforN76775 ? (jforN76775 := false, true) : (l_row++, true)) && ((l_row < l_sizeY))) {
                l_discoveryCalculation := (this.f_mathUtil.abs_1(JR.i32(l_column - l_targetColumn)) + this.f_mathUtil.abs_1(JR.i32(l_row - l_targetRow)))
                l_node := this.f_costArray[l_column + 1][l_row + 1]
                l_node.f_pathFindingNodeCostInfoP.f_totalCostP := 0
                l_node.f_pathFindingNodeCostInfoP.f_costToEndP := l_discoveryCalculation
            }
        }
        l_startNode := this.f_costArray[l_start.getColumn_0() + 1][l_start.getRow_0() + 1]
        this.f_openPriorityQueue.add_1(l_startNode)
        l_multipassState.f_step++
    }
    findPathEnd_3(l_start, l_target, l_multipassState) {
        l_geographicMapInterface := this.f_geographicMapInterface
        l_basicGeographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
        l_allBinaryTiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_targetNode := this.f_costArray[l_target.getColumn_0() + 1][l_target.getRow_0() + 1]
        l_current := JNull
        l_total := 0
        Loop {
            l_current := this.f_openPriorityQueue.poll_0()
            this.f_closedSet.add_1(l_current)
            if (l_current.equals_1(l_targetNode)) {
                return this.extractPath_2(l_start, l_current)
            }
            l_neighbor := JNull
            l_neighborInfo := JNull
            l_calculatedCost := 0
            l_column := JR.i32(l_current.f_geographicMapCellPosition.getColumn_0() - 1)
            jforN77948 := true
            while ((jforN77948 ? (jforN77948 := false, true) : (l_column++, true)) && ((l_column < JR.i32(l_current.f_geographicMapCellPosition.getColumn_0() + 2)))) {
                l_row := JR.i32(l_current.f_geographicMapCellPosition.getRow_0() - 1)
                jforN77956 := true
                while ((jforN77956 ? (jforN77956 := false, true) : (l_row++, true)) && ((l_row < JR.i32(l_current.f_geographicMapCellPosition.getRow_0() + 2)))) {
                    if ((((((l_column > 0) && (l_row > 0)) && (l_column < l_allBinaryTiledLayer.getColumns_0())) && (l_row < l_allBinaryTiledLayer.getRows_0())) && l_geographicMapInterface.isOnMap_1(l_basicGeographicMapCellPositionFactory.getAt_2(l_column, l_row)))) {
                        l_neighbor := this.f_costArray[l_column + 1][l_row + 1]
                        if (this.f_closedSet.contains_1(l_neighbor)) {
                            continue
                        }
                        l_neighborInfo := l_neighbor.f_pathFindingNodeCostInfoP
                        l_calculatedCost := ((l_neighborInfo.f_costToEndP + l_neighborInfo.f_costFromStartP) + l_current.f_pathFindingNodeCostInfoP.f_totalCostP)
                        if (((l_calculatedCost < l_neighborInfo.f_totalCostP) || (!this.f_openPriorityQueue.contains_1(l_neighbor)))) {
                            l_neighborInfo.f_totalCostP := l_calculatedCost
                            l_neighbor.f_parent := l_current
                            if ((!this.f_openPriorityQueue.contains_1(l_neighbor))) {
                                if (l_geographicMapInterface.isOfFourDirections_2(l_current.f_geographicMapCellPosition, l_neighbor.f_geographicMapCellPosition)) {
                                    this.f_openPriorityQueue.add_1(l_neighbor)
                                }
                            }
                        }
                    }
                }
            }
            l_total++
            if ((l_total > 10)) {
                return this.f_basicArrayListUtil.getImmutableInstance_0()
            }
        } Until !((!this.f_openPriorityQueue.isEmpty_0()))
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    extractPath_2(l_start, l_current) {
        l_path := BasicArrayListD().jinit_BasicArrayListD_0()
        while ((!JR.eq(l_current.f_parent, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            l_path.add_1(l_current.f_geographicMapCellPosition)
            l_current := l_current.f_parent
        }
        l_path.add_1(l_start)
        this.f_basicArrayListUtil.reverse_1(l_path)
        return l_path
    }
}


