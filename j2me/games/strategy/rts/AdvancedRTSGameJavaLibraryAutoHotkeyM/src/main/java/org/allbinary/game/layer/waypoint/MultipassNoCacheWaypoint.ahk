; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class MultipassNoCacheWaypoint extends WaypointBase {
    static jinterfaces := " BuildingEventListenerInterface "
    f_logUtil := JNull
    f_ownerLayer := JNull

    initFields_MultipassNoCacheWaypoint() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_MultipassNoCacheWaypoint_2(l_ownerLayer, l_sound) {
        this.jinit_WaypointBase_1(l_sound)
        this.initFields_MultipassNoCacheWaypoint()
        this.f_ownerLayer := l_ownerLayer
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
    }
    releaseCachedPaths_0() {
    }
    getPathFindingInfo_1(l_geographicMapCellPosition) {
        l_startGeographicMapCellPosition := l_geographicMapCellPosition
        l_endGeographicMapCellPosition := this.getEndGeographicMapCellPosition_1(l_startGeographicMapCellPosition)
        if ((l_endGeographicMapCellPosition == JNull)) {
            return PathFindingInfo.f_NULL_PATH_FINDING_INFO
        }
        if ((JR.eq(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition))) {
            if (this.f_ownerLayer.shouldHandleStartSameAsEnd_0()) {
                return PathFindingInfo.f_NULL_PATH_FINDING_INFO
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(("Start should not be End: " . JR.str(l_endGeographicMapCellPosition))))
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
        return l_pathFindingInfo
    }
    getPathsList_3(l_geographicMapCellPosition, l_pathFindingInfo, l_multipassState) {
        try {
            if ((l_pathFindingInfo == JNull)) {
                this.f_logUtil.putF_3(("pathFindingInfo: " . JR.str(l_pathFindingInfo)), this, "getPathsList")
                return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            }
            l_geographicMapCompositeInterface := this.f_allBinaryGameLayerManagerP
            l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
            l_list := PathGenerator.getInstance_0().createN_4(l_geographicMapInterface, l_pathFindingInfo, 2, l_multipassState)
            if (((l_list != JNull) && (!JR.eq(l_list, BasicArrayListUtil.getInstance_0().getImmutableInstance_0())))) {
                if ((l_list.size_0() < 1)) {
                    throw JR.throwable(Exception().jinit_Exception_1("Path may have been cleared by clearing caching"))
                }
                return l_list
            }
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        } catch Any as jcaughtN81067e {
            jcaughtN81067 := JR.caught(jcaughtN81067e)
            if (JR.instanceOf(jcaughtN81067, "Exception")) {
                l_e := jcaughtN81067
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getPathsList", l_e)
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            } else {
                throw jcaughtN81067
            }
        }
    }
    getEndGeographicMapCellPosition_1(l_startGeographicMapCellPosition) {
        l_endList := this.f_ownerLayer.getEndGeographicMapCellPositionList_0()
        l_endGeographicMapCellPosition := BasicArrayListUtil.getInstance_0().getRandom_1(l_endList)
        if ((JR.eq(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition))) {
            l_index := JR.i32(l_endList.size_0() - 1)
            jforN82021 := true
            while ((jforN82021 ? (jforN82021 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_endGeographicMapCellPosition := l_endList.get_1(l_index)
                if ((!JR.eq(l_startGeographicMapCellPosition, l_endGeographicMapCellPosition))) {
                    break
                }
            }
        }
        return l_endGeographicMapCellPosition
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onBuildingEvent_1(l_event) {
    }
    reset_0() {
        this.getConnectedWaypointList_0().clear_0()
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


