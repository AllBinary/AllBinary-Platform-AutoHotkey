; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class Waypoint2SelectedLogHelper extends Waypoint2LogHelper {
    f_logUtil := JNull
    f_commonSeps := JNull
    f_positionStrings := JNull
    f_stringUtil := JNull
    f_ENEMY_POSSIBLE_TARGET := JNull
    f_CLOSE_RANGE := JNull
    f_SENSOR_RANGE := JNull
    f_ONLY_TARGETS := JNull
    f_SHORTER_THAN_CURRENT_TARGET_DISTANCE := JNull
    f_CURRENT_TARGET_DESTROYED := JNull
    f_CURRENT_TARGET_NOT_AVAILABLE := JNull
    f_PROCESS_POSSIBLE_TARGET := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "Waypoint2SelectedLogHelper")
            return
        Waypoint2SelectedLogHelper.f_instanceC := Waypoint2SelectedLogHelper().jinit_Waypoint2SelectedLogHelper_0()
    }

    initFields_Waypoint2SelectedLogHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_positionStrings := PositionStrings.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_ENEMY_POSSIBLE_TARGET := " Enemy Possible Target: "
        this.f_CLOSE_RANGE := "closeRange: "
        this.f_SENSOR_RANGE := " sensorRange: "
        this.f_ONLY_TARGETS := " Only Targets: "
        this.f_SHORTER_THAN_CURRENT_TARGET_DISTANCE := " isShorterThanCurrentTargetDistance: "
        this.f_CURRENT_TARGET_DESTROYED := " isCurrentTargetDestroyed: "
        this.f_CURRENT_TARGET_NOT_AVAILABLE := " isCurrentTargetNotAvailable: "
        this.f_PROCESS_POSSIBLE_TARGET := "selected: processPossibleTarget1"
    }

    jinit_Waypoint2SelectedLogHelper_0() {
        this.jinit_Waypoint2LogHelper_0()
        this.initFields_Waypoint2SelectedLogHelper()
        return this
    }
    static getInstance_0() {
        return Waypoint2SelectedLogHelper.f_instanceC
    }
    initRange_3(l_associatedAdvancedRTSGameLayer, l_closeRange, l_sensorRange) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_CLOSE_RANGE)
        l_stringBuffer.appendint_1(l_closeRange)
        l_stringBuffer.append_1(this.f_SENSOR_RANGE)
        l_stringBuffer.appendint_1(l_sensorRange)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: initRange")
    }
    processPossibleTarget_6(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed) {
        if ((l_waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0() && l_waypointBehaviorBase.isInSensorRange_2(l_layerInterface, l_anotherTargetDistance))) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
            l_stringBuffer.append_1(this.f_ONLY_TARGETS)
            l_stringBuffer.appendboolean_1(l_waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0())
            l_stringBuffer.append_1(this.f_SHORTER_THAN_CURRENT_TARGET_DISTANCE)
            l_stringBuffer.appendboolean_1(l_isShorterThanCurrentTargetDistance)
            l_stringBuffer.append_1(this.f_CURRENT_TARGET_DESTROYED)
            l_stringBuffer.appendboolean_1(l_isCurrentTargetDestroyed)
            l_stringBuffer.append_1(this.f_CURRENT_TARGET_NOT_AVAILABLE)
            l_stringBuffer.appendboolean_1(((l_waypointBehaviorBase.getCurrentTargetLayerInterface_0() == JNull)))
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_PROCESS_POSSIBLE_TARGET)
        }
    }
    processSetTarget_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_waypointBehaviorBase.getCurrentTargetingStateString_0())
        l_stringBuffer.append_1(this.f_ENEMY_POSSIBLE_TARGET)
        l_stringBuffer.append_1(l_layerInterface.getName_0())
        l_stringBuffer.append_1(" anotherTargetDistance: ")
        l_stringBuffer.appendint_1(l_anotherTargetDistance)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: processPossibleTarget2")
    }
    processPossibleTargetCloser_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_waypointBehaviorBase.getCurrentTargetingStateString_0())
        l_stringBuffer.append_1(this.f_ENEMY_POSSIBLE_TARGET)
        l_stringBuffer.append_1(l_layerInterface.getName_0())
        l_stringBuffer.append_1(" anotherTargetDistance: ")
        l_stringBuffer.appendint_1(l_anotherTargetDistance)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: processPossibleTarget3")
    }
    setTarget_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_waypointBehaviorBase.getName_0())
        l_stringBuffer.append_1(" targeting: ")
        l_stringBuffer.append_1(l_layerInterface.getName_0())
        l_stringBuffer.append_1(" at: ")
        l_stringBuffer.appendint_1(l_anotherTargetDistance)
        l_stringBuffer.append_1(" instead of: ")
        l_stringBuffer.append_1(l_waypointBehaviorBase.getCurrentTargetingStateString_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: setTarget")
    }
    setTargetPath_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3("Target Destroyed", this, "selected: setTargetPath")
    }
    setTargetPathIgnoreNewPath_2(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(" Set Path To Target: ")
        l_stringBuffer.append_1(l_waypointBehaviorBase.getCurrentTargetLayerInterface_0().getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_waypointBehaviorBase.getCurrentTargetLayerInterface_0()))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: setTargetPath")
    }
    processWaypoint_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_targetLayer, l_size) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(" Size: ")
        l_stringBuffer.appendint_1(l_size)
        l_stringBuffer.append_1(" Waypoint: ")
        l_stringBuffer.append_1(l_targetLayer.getName_0())
        l_stringBuffer.append_1(" Target: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_waypointBehaviorBase.getCurrentTargetLayerInterface_0()))
        l_stringBuffer.append_1(" isTrackingWaypoint: ")
        l_stringBuffer.appendboolean_1(l_waypointBehaviorBase.isTrackingWaypoint_0())
        l_stringBuffer.append_1(" WaypointOverridesAttacking: ")
        l_stringBuffer.appendboolean_1(l_waypointBehaviorBase.isWaypointOverridesAttacking_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: processWaypoint")
    }
    processWaypointTracked_2(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(" currentPathGeographicMapCellPosition: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_waypointBehaviorBase.getCurrentPathGeographicMapCellPosition_0()))
        l_stringBuffer.append_1(" nextUnvisitedPathGeographicMapCellPosition: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()))
        l_stringBuffer.append_1(" Tracked: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_waypointBehaviorBase.getCurrentGeographicMapCellHistory_0().getTracked_0()))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: processWaypoint")
    }
    processWaypointTrackedVisit_2(l_associatedAdvancedRTSGameLayer, l_geographicMapCellPosition) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(" Visited: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_geographicMapCellPosition))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: processWaypoint")
    }
    processWaypointTrackedWithoutProgress_2(l_associatedAdvancedRTSGameLayer, l_reason) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(l_reason).toString_0(), this, "turnTo")
    }
    wander_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(l_associatedAdvancedRTSGameLayer.getName_0(), this, "wander")
    }
    targetDestroyed_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" Target Destroyed").toString_0(), this, "selected: processTargeting")
    }
    processTargeting_3(l_associatedAdvancedRTSGameLayer, l_dx, l_dy) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_positionStrings.f_DX_LABEL)
        l_stringBuffer.appendint_1(l_dx)
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_positionStrings.f_DY_LABEL)
        l_stringBuffer.appendint_1(l_dy)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: processTargeting")
    }
    processTargetingNonWayPoint_3(l_associatedAdvancedRTSGameLayer, l_dx, l_dy) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(" Targeting Non Waypoint ")
        l_stringBuffer.append_1(this.f_positionStrings.f_DX_LABEL)
        l_stringBuffer.appendint_1(l_dx)
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_positionStrings.f_DY_LABEL)
        l_stringBuffer.appendint_1(l_dy)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: processTargeting")
    }
    removeWaypoint_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_waypointLayer, l_reason) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_unitWaypointBehavior2.getName_0())
        l_stringBuffer.append_1(" remove: ")
        l_stringBuffer.append_1(l_waypointLayer.getName_0())
        l_stringBuffer.append_1(" because: ")
        l_stringBuffer.append_1(l_reason)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: removeWaypoint")
    }
    removeWaypointList_3(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_list) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_unitWaypointBehavior2.getName_0())
        l_stringBuffer.append_1(" Waypoints: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_list))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: removeWaypoint")
    }
    removeWaypointClear_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" Clearing removed waypoint").toString_0(), this, "selected: removeWaypoint")
    }
    clearTarget_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" Cleared Target").toString_0(), this, "selected: clearTarget")
    }
    addWaypointFromUser_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(" Adding Waypoint to Selected: ")
        l_stringBuffer.append_1(l_advancedRTSGameLayer.getName_0())
        if ((l_advancedRTSGameLayer.getParentLayer_0() != JNull)) {
            l_stringBuffer.append_1(" With Parent: ")
            l_stringBuffer.append_1(l_advancedRTSGameLayer.getParentLayer_0().getName_0())
        }
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: onWaypointEvent")
    }
    targetMovedSoRetarget_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" - target moved so retargeting").toString_0(), this, "turnTo")
    }
}


