; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class WaypointLayerInterface extends JObject {

    jinit_WaypointLayerInterface_0() {
        return this
    }
    init_2(l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList) {
        throw JR.abstractMethod("init")
    }
    getMoveOutOfBuildAreaPath_1(l_geographicMapCellPosition) {
        throw JR.abstractMethod("getMoveOutOfBuildAreaPath")
    }
    setClosestGeographicMapCellHistory_1(l_pathsList) {
        throw JR.abstractMethod("setClosestGeographicMapCellHistory")
    }
    teleportTo_1(l_geographicMapCellPosition) {
        throw JR.abstractMethod("teleportTo")
    }
    setLoad_1(l_resource) {
        throw JR.abstractMethod("setLoad")
    }
    getSurroundingGeographicMapCellPositionList_0() {
        throw JR.abstractMethod("getSurroundingGeographicMapCellPositionList")
    }
    isSelected_0() {
        throw JR.abstractMethod("isSelected")
    }
    shouldAddWaypointFromBuilding_0() {
        throw JR.abstractMethod("shouldAddWaypointFromBuilding")
    }
    isShowMoreCaptionStates_0() {
        throw JR.abstractMethod("isShowMoreCaptionStates")
    }
    trackTo_1(l_reason) {
        throw JR.abstractMethod("trackTo")
    }
    trackToDXY_2(l_dx, l_dy) {
        throw JR.abstractMethod("trackToDXY")
    }
    buildingChase_2(l_allbinaryLayer, l_cellPosition) {
        throw JR.abstractMethod("buildingChase")
    }
    getTrackingEvent_0() {
        throw JR.abstractMethod("getTrackingEvent")
    }
    allStop_0() {
        throw JR.abstractMethod("allStop")
    }
    isWaypointListEmptyOrOnlyTargets_0() {
        throw JR.abstractMethod("isWaypointListEmptyOrOnlyTargets")
    }
    getCurrentGeographicMapCellPosition_0() {
        throw JR.abstractMethod("getCurrentGeographicMapCellPosition")
    }
    getTopLeftGeographicMapCellPosition_0() {
        throw JR.abstractMethod("getTopLeftGeographicMapCellPosition")
    }
    getCaptionAnimationHelper_0() {
        throw JR.abstractMethod("getCaptionAnimationHelper")
    }
    getWaypointBehavior_0() {
        throw JR.abstractMethod("getWaypointBehavior")
    }
    getWaypointLogHelper_0() {
        throw JR.abstractMethod("getWaypointLogHelper")
    }
    getWaypoint2LogHelper_0() {
        throw JR.abstractMethod("getWaypoint2LogHelper")
    }
    getWaypointRunnableLogHelper_0() {
        throw JR.abstractMethod("getWaypointRunnableLogHelper")
    }
}


