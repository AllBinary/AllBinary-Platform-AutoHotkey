; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class Waypoint extends WaypointBase {
    static jinterfaces := " BuildingEventListenerInterface "
    f_logUtil := JNull
    f_basicArrayListUtil := JNull
    f_ownerLayer := JNull
    f_endList := JNull
    f_paths := JNull

    initFields_Waypoint() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
        this.f_endList := this.f_basicArrayListUtil.getImmutableInstance_0()
        this.f_paths := this.f_basicArrayListUtil.f_NULL_ARRAY_OF_ARRAY
    }
    jinit_Waypoint_2(l_ownerLayer, l_sound) {
        this.jinit_WaypointBase_1(l_sound)
        this.initFields_Waypoint()
        this.f_ownerLayer := l_ownerLayer
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        if ((!JR.eq(this.f_paths, this.f_basicArrayListUtil.f_NULL_ARRAY_OF_ARRAY))) {
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
        }
        this.f_endList := this.f_ownerLayer.getEndGeographicMapCellPositionList_0()
        this.f_paths := JR.newArray2(l_tiledLayer.getColumns_0(), l_tiledLayer.getRows_0(), JNull)
        this.clearPaths_0()
    }
    releaseCachedPaths_0() {
        l_columnIndex := this.f_paths.Length
        while ((((--l_columnIndex) >= 0))) {
            l_rowIndex := this.f_paths.Length
            while ((((--l_rowIndex) >= 0))) {
                l_pathsList := this.f_paths[l_columnIndex + 1][l_rowIndex + 1]
                if ((!JR.eq(l_pathsList, this.f_basicArrayListUtil.getImmutableInstance_0()))) {
                    BasicGeographicMapExtractedPathsCacheFactory.getInstance_0().release_1(l_pathsList)
                }
            }
        }
    }
    getPathsListFromCacheOnly_1(l_geographicMapCellPosition) {
        return this.f_paths[l_geographicMapCellPosition.getColumn_0() + 1][l_geographicMapCellPosition.getRow_0() + 1]
    }
    getPathsListRunnable_1(l_geographicMapCellPosition) {
        l_pathsList := this.f_paths[l_geographicMapCellPosition.getColumn_0() + 1][l_geographicMapCellPosition.getRow_0() + 1]
        if ((JR.eq(l_pathsList, this.f_basicArrayListUtil.getImmutableInstance_0()))) {
            l_pathsList := this.createPaths_1(l_geographicMapCellPosition)
            this.f_paths[l_geographicMapCellPosition.getColumn_0() + 1][l_geographicMapCellPosition.getRow_0() + 1] := l_pathsList
        }
        return l_pathsList
    }
    getEndGeographicMapCellPosition_1(l_startGeographicMapCellPosition) {
        l_endGeographicMapCellPosition := this.f_basicArrayListUtil.getRandom_1(this.f_endList)
        if ((JR.eq(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition))) {
            l_index := JR.i32(this.f_endList.size_0() - 1)
            jforN81549 := true
            while ((jforN81549 ? (jforN81549 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_endGeographicMapCellPosition := this.f_endList.get_1(l_index)
                if ((!JR.eq(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition))) {
                    break
                }
            }
        }
        return l_endGeographicMapCellPosition
    }
    createPaths_1(l_startGeographicMapCellPosition) {
        if ((this.f_endList.size_0() == 0)) {
            return this.f_basicArrayListUtil.getImmutableInstance_0()
        }
        l_endGeographicMapCellPosition := this.getEndGeographicMapCellPosition_1(l_startGeographicMapCellPosition)
        if ((l_endGeographicMapCellPosition == JNull)) {
            return this.f_basicArrayListUtil.getImmutableInstance_0()
        }
        if ((JR.eq(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition))) {
            if (this.f_ownerLayer.shouldHandleStartSameAsEnd_0()) {
                return this.f_basicArrayListUtil.getImmutableInstance_0()
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(("Start should not be End: " . JR.str(this.f_endList.size_0()))))
            }
        }
        l_geographicMapCompositeInterface := this.f_allBinaryGameLayerManagerP
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        l_raceTrackGeographicMap := l_geographicMapInterface
        l_raceTrackGeographicMapCellTypeFactory := l_raceTrackGeographicMap.getGeographicMapCellTypeFactory_0()
        l_customMapGenerator := l_raceTrackGeographicMap.getCustomMapGenerator_0()
        l_customMapGenerator.copyMapIntoCustomMap_0()
        l_customMapArray := l_customMapGenerator.getCustomMapArray_0()
        l_customMapArray[l_startGeographicMapCellPosition.getRow_0() + 1][l_startGeographicMapCellPosition.getColumn_0() + 1] := l_raceTrackGeographicMapCellTypeFactory.getStartType_0()
        l_customMapArray[l_endGeographicMapCellPosition.getRow_0() + 1][l_endGeographicMapCellPosition.getColumn_0() + 1] := l_raceTrackGeographicMapCellTypeFactory.getEndType_0()
        l_pathFindingInfo := PathFindingInfoFactory.getInstance_0().getInstancePathFindingInfo_2(l_raceTrackGeographicMap, l_customMapArray)
        l_list := PathGenerator.getInstance_0().getInstanceNoCache_3(l_geographicMapInterface, l_pathFindingInfo, 2)
        if ((l_list.size_0() < 1)) {
            throw JR.throwable(Exception().jinit_Exception_1("Path may have been cleared by clearing caching"))
        }
        return l_list
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onBuildingEvent_1(l_event) {
        this.clearPaths_0()
    }
    clearPaths_0() {
        l_columnIndex := this.f_paths.Length
        while ((((--l_columnIndex) >= 0))) {
            l_rowIndex := this.f_paths.Length
            while ((((--l_rowIndex) >= 0))) {
                this.f_paths[l_columnIndex + 1][l_rowIndex + 1] := this.f_basicArrayListUtil.getImmutableInstance_0()
            }
        }
    }
    reset_0() {
        this.getConnectedWaypointList_0().clear_0()
        this.releaseCachedPaths_0()
    }
    visit_1(l_unitLayer) {
        if ((!JR.eq(l_unitLayer.getGroupInterface_0()[1], this.f_ownerLayer.getGroupInterface_0()[1]))) {
            return
        }
        l_size := this.getConnectedWaypointList_0().size_0()
        if ((l_size > 0)) {
            l_unitWaypointBehavior := l_unitLayer.getWaypointBehavior_0()
            while ((this.getConnectedWaypointList_0().size_0() > 0)) {
                l_rtsLayer := this.getConnectedWaypointList_0().get_1(0)
                if (l_rtsLayer.isDestroyed_0()) {
                    this.getConnectedWaypointList_0().remove_1(l_rtsLayer)
                } else {
                    l_unitLayer.handleCost_1(this.f_ownerLayer)
                    l_unitWaypointBehavior.insertWaypoint_2(0, l_rtsLayer)
                    break
                }
            }
        }
    }
}


