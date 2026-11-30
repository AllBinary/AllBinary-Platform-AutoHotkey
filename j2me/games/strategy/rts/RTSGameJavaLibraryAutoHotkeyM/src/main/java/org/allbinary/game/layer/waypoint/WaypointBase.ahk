; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class WaypointBase extends JObject {
    static jinterfaces := " EventListenerInterface "
    f_connectedWaypointList := JNull
    f_sound := JNull
    f_allBinaryGameLayerManagerP := JNull
    static f_NULL_WAYPOINT_BASE := JNull

    static __New() {
        if (this.Prototype.__Class != "WaypointBase")
            return
        WaypointBase.f_NULL_WAYPOINT_BASE := WaypointBase().jinit_WaypointBase_1(NoSound.getInstance_0())
    }

    initFields_WaypointBase() {
        this.f_connectedWaypointList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_allBinaryGameLayerManagerP := AllBinaryGameLayerManager.getNullInstance_0()
    }
    jinit_WaypointBase_1(l_sound) {
        this.jinit_JObject_0()
        this.initFields_WaypointBase()
        this.f_sound := l_sound
        return this
    }
    getSound_0() {
        return this.f_sound
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        this.f_allBinaryGameLayerManagerP := l_allBinaryGameLayerManager
    }
    getConnectedWaypointList_0() {
        return this.f_connectedWaypointList
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    getPathFindingInfo_1(l_geographicMapCellPosition) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getPathsList_3(l_geographicMapCellPosition, l_pathFindingInfo, l_multipassState) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getPathsListRunnable_1(l_geographicMapCellPosition) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getPathsListFromCacheOnly_1(l_geographicMapCellPosition) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    visit_1(l_unitLayer) {
    }
    reset_0() {
    }
    getType_0() {
        return 0
    }
}


