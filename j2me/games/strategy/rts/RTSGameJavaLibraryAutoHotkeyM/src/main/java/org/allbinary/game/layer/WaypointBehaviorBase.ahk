; Generated Code Do Not Modify
; package org.allbinary.game.layer

class WaypointBehaviorBase extends JObject {
    static jinterfaces := " TickableInterface "
    f_ownedWaypointList := JNull
    f_waypointOverridesAttacking := false
    f_waypoint := JNull
    f_steeringVisitorList := JNull

    initFields_WaypointBehaviorBase() {
        this.f_waypointOverridesAttacking := true
        this.f_waypoint := WaypointBase.f_NULL_WAYPOINT_BASE
        this.f_steeringVisitorList := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_WaypointBehaviorBase_0() {
        this.jinit_JObject_0()
        this.initFields_WaypointBehaviorBase()
        this.f_ownedWaypointList := BasicArrayListS().jinit_BasicArrayListS_1(1)
        return this
    }
    getName_0() {
        return JR.getClass(this).getName_0()
    }
    isRunning_0() {
        return false
    }
    processTick_1(l_allBinaryLayerManager) {
    }
    getOwnedWaypointList_0() {
        return this.f_ownedWaypointList
    }
    getWaypoint_0() {
        return this.f_waypoint
    }
    setWaypoint_1(l_waypoint) {
        this.f_waypoint := l_waypoint
    }
    getSteeringVisitorList_0() {
        return this.f_steeringVisitorList
    }
    getMovementLogicAsString_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    isWaypointListEmptyOrOnlyTargets_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    isInSensorRange_2(l_layerInterface, l_targetDistance) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getCurrentTargetLayerInterface_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getCurrentTargetingStateString_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    isTrackingWaypoint_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getCurrentPathGeographicMapCellPosition_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getCurrentGeographicMapCellHistory_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    isWaypointOverridesAttacking_0() {
        return this.f_waypointOverridesAttacking
    }
    getNextUnvisitedPathGeographicMapCellPosition_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    needToMove_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setWaypointPathsList_1(l_waypointPathsList) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getWaypointPathsList_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setTarget_1(l_layerInterface) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setTargetWithDistance_2(l_layerInterface, l_anotherTargetDistance) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    clearTarget_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    updatePathOnTargetMove_1(l_reason) {
    }
}


