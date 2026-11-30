; Generated Code Do Not Modify
; package org.allbinary.game.layer.unit

class UnitWaypointBehavior extends WaypointBehaviorBase {
    static jinterfaces := " WaypointEventListenerInterface "
    f_commonSeps := JNull
    f_unitWaypointStrings := JNull
    f_longWeaponRange := 0
    f_sensorAction := JNull
    f_completeTimeDelayHelper := JNull
    f_currentGeographicMapCellHistoryP := JNull
    f_lastPathGeographicMapCellPosition := JNull
    f_currentPathGeographicMapCellPosition := JNull
    f_FAKE_WAYPOINT_LAYER := JNull
    f_targetList := JNull
    f_possibleTargetList := JNull
    f_associatedAdvancedRTSGameLayer := JNull
    f_moving := false
    f_movingFromStopped := false
    f_waypointPathsListP := JNull
    f_currentTargetDistance := 0
    f_currentTargetLayerInterfaceP := JNull
    f_trackingWaypoint := false
    f_repeatedToLong := JNull

    initFields_UnitWaypointBehavior() {
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_unitWaypointStrings := UnitWaypointStrings.getInstance_0()
        this.f_longWeaponRange := 0
        this.f_sensorAction := SensorActionFactory.getInstance_0().f_ATTACK
        this.f_lastPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_currentPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_moving := false
        this.f_movingFromStopped := false
        this.f_waypointPathsListP := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        this.f_currentTargetDistance := JInteger.f_MAX_VALUE
        this.f_currentTargetLayerInterfaceP := CollidableDestroyableDamageableLayer.getNullInstance_0()
        this.f_repeatedToLong := TimeDelayHelper().jinit_TimeDelayHelper_1(22000)
    }
    jinit_UnitWaypointBehavior_2(l_associatedAdvancedRTSGameLayer, l_fakeWaypoint) {
        this.jinit_WaypointBehaviorBase_0()
        this.initFields_UnitWaypointBehavior()
        this.f_associatedAdvancedRTSGameLayer := l_associatedAdvancedRTSGameLayer
        this.f_completeTimeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(30000)
        this.f_targetList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_possibleTargetList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.setWaypointPathsList_1(BasicArrayListUtil.getInstance_0().getImmutableInstance_0())
        this.f_currentGeographicMapCellHistoryP := GeographicMapCellHistory().jinit_GeographicMapCellHistory_0()
        this.f_FAKE_WAYPOINT_LAYER := l_fakeWaypoint
        return this
    }
    initRange_1(l_weaponRange) {
        this.f_longWeaponRange := JR.idiv(l_weaponRange, 2)
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onWaypointEvent_1(l_event) {
        l_advancedRTSGameLayer := l_event.getRtsLayer_0()
        this.f_associatedAdvancedRTSGameLayer.f_waypointLogHelperP.onWaypointEvent_2(this.f_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer)
        if (this.f_associatedAdvancedRTSGameLayer.isSelected_0()) {
            this.addWaypointFromUser_1(l_advancedRTSGameLayer)
        } else if (l_advancedRTSGameLayer.shouldAddWaypointFromBuilding_0()) {
            this.addWaypointFromBuilding_1(l_advancedRTSGameLayer)
        }
    }
    addWaypointFromUser_1(l_advancedRTSGameLayer) {
    }
    addWaypointFromBuilding_1(l_advancedRTSGameLayer) {
        if (((JR.eq(l_advancedRTSGameLayer, PrimaryWaypointHelper.getInstance_0().getWaypointLayer_0())) || (JR.eq(l_advancedRTSGameLayer.getParentLayer_0(), this.f_associatedAdvancedRTSGameLayer.getParentLayer_0())))) {
            if ((!this.f_targetList.contains_1(l_advancedRTSGameLayer))) {
                this.f_associatedAdvancedRTSGameLayer.f_waypointLogHelperP.addWaypointFromBuilding_2(this.f_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer)
                if (l_advancedRTSGameLayer.isDestroyed_0()) {
                    throw JR.throwable(Exception().jinit_Exception_1(("Trying to add a dead: " . JR.str(l_advancedRTSGameLayer))))
                }
                this.f_targetList.add_1(l_advancedRTSGameLayer)
                this.f_associatedAdvancedRTSGameLayer.f_waypointLogHelperP.addWaypointFromBuildingList_3(this.f_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer, this.f_targetList)
            }
        }
    }
    isWaypointListEmptyOrOnlyTargets_0() {
        return false
    }
    insertWaypoint_2(l_index, l_rtsLayer) {
        if (this.canInsertWaypoint_2(l_index, l_rtsLayer)) {
            this.f_associatedAdvancedRTSGameLayer.f_waypointLogHelperP.insertWaypoint_4(this.f_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, this.getName_0())
            if (l_rtsLayer.isDestroyed_0()) {
                throw JR.throwable(Exception().jinit_Exception_1(("Trying to add a dead: " . JR.str(l_rtsLayer))))
            }
            this.f_targetList.addAt_2(l_index, l_rtsLayer)
            this.f_associatedAdvancedRTSGameLayer.f_waypointLogHelperP.insertWaypointList_5(this.f_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, this.getName_0(), this.f_targetList)
            return true
        }
        return false
    }
    move_0() {
        if (this.isMoving_0()) {
            this.setMovingFromStopped_1(false)
        } else {
            this.setMovingFromStopped_1(true)
        }
        this.setMoving_1(false)
    }
    setRandomGeographicMapCellHistory_1(l_pathsList) {
        l_size := l_pathsList.size_0()
        this.f_associatedAdvancedRTSGameLayer.f_waypointLogHelperP.setRandomGeographicMapCellHistoryList_2(this.f_associatedAdvancedRTSGameLayer, l_pathsList)
        if ((l_size > 0)) {
            l_geographicMapCellPositionBasicArrayList := BasicArrayListUtil.getInstance_0().getRandom_1(l_pathsList)
            this.setGeographicMapCellHistoryPath_1(l_geographicMapCellPositionBasicArrayList)
        }
    }
    setGeographicMapCellHistoryPath_1(l_geographicMapCellPositionBasicArrayList) {
        this.f_lastPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        if (this.f_associatedAdvancedRTSGameLayer.f_showMoreCaptionStates) {
            this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_PATHING, BasicColorFactory.getInstance_0().f_GREEN)
        }
        this.f_currentGeographicMapCellHistoryP.init_0()
        this.f_associatedAdvancedRTSGameLayer.init_2(this.f_currentGeographicMapCellHistoryP, l_geographicMapCellPositionBasicArrayList)
        this.setTrackingWaypoint_1(true)
        this.getCompleteTimeDelayHelper_0().setStartTimeTNT_0()
    }
    canInsertWaypoint_2(l_index, l_rtsLayer) {
        if ((this.f_targetList.size_0() > 4)) {
        } else if (this.f_targetList.contains_1(l_rtsLayer)) {
        } else {
            return true
        }
        return false
    }
    addBuildingChase_2(l_allbinaryLayer, l_cellPosition) {
    }
    moveAwayFromBuilding_1(l_buildingLayer) {
        l_geographicMapCellPosition := this.f_associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
        l_list := l_buildingLayer.f_geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
        if (l_list.contains_1(l_geographicMapCellPosition)) {
            if (this.insertWaypoint_2(0, this.f_FAKE_WAYPOINT_LAYER)) {
                this.f_associatedAdvancedRTSGameLayer.f_waypointLogHelperP.moveAwayFromBuilding_1(this.f_associatedAdvancedRTSGameLayer)
                this.setCurrentTargetLayerInterface_1(this.f_FAKE_WAYPOINT_LAYER)
                l_pathsList := l_buildingLayer.getMoveOutOfBuildAreaPath_1(l_geographicMapCellPosition)
                this.f_associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory_1(l_pathsList)
            }
        }
    }
    needToMove_0() {
        this.f_associatedAdvancedRTSGameLayer.f_waypointLogHelperP.needToMove_2(this.f_associatedAdvancedRTSGameLayer, this)
        if (((this.isTrackingWaypoint_0() || (JR.eq(this.f_sensorAction, SensorActionFactory.getInstance_0().f_EVADE))) || (((!JR.eq(this.f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0())) && (this.getCurrentTargetDistance_0() >= JR.i32(this.f_longWeaponRange + this.f_currentTargetLayerInterfaceP.getHalfHeight_0())))))) {
            this.f_repeatedToLong.setStartTimeTNT_0()
            return true
        }
        if (this.f_repeatedToLong.isTimeTNT_0()) {
            l_message := ("Repeating too long: " . JR.str(this.getMovementLogicAsString_0()))
            ForcedLogUtil.log_2(l_message, this.f_associatedAdvancedRTSGameLayer)
        }
        return false
    }
    getMovementLogicAsString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("isTrackingWaypoint: ")
        l_stringBuffer.appendboolean_1(this.isTrackingWaypoint_0())
        l_stringBuffer.append_1(" sensorAction: ")
        l_stringBuffer.append_1(this.f_sensorAction.f_name)
        l_stringBuffer.append_1(" getCurrentTargetLayerInterface: ")
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(this.f_currentTargetLayerInterfaceP))
        if ((!JR.eq(this.f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            l_stringBuffer.append_1(" Target Range: ")
            l_stringBuffer.appendint_1(this.getCurrentTargetDistance_0())
            l_stringBuffer.append_1(" >= ")
            l_stringBuffer.appendint_1(JR.i32(this.f_longWeaponRange + this.f_currentTargetLayerInterfaceP.getHalfHeight_0()))
        }
        return l_stringBuffer.toString_0()
    }
    isMovingFromStopped_0() {
        return this.f_movingFromStopped
    }
    setMovingFromStopped_1(l_movingFromStopped) {
        this.f_movingFromStopped := l_movingFromStopped
    }
    setWaypointPathsList_1(l_waypointPathsList) {
        this.f_waypointPathsListP := l_waypointPathsList
    }
    getWaypointPathsList_0() {
        return this.f_waypointPathsListP
    }
    isMoving_0() {
        return this.f_moving
    }
    setMoving_1(l_moving) {
        this.f_moving := l_moving
    }
    isTrackingWaypoint_0() {
        return this.f_trackingWaypoint
    }
    getPossibleTargetList_0() {
        return this.f_possibleTargetList
    }
    setLastPathGeographicMapCellPosition_1(l_lastPathGeographicMapCellPosition) {
        this.f_lastPathGeographicMapCellPosition := l_lastPathGeographicMapCellPosition
    }
    getLastPathGeographicMapCellPosition_0() {
        return this.f_lastPathGeographicMapCellPosition
    }
    setCurrentPathGeographicMapCellPosition_1(l_currentPathGeographicMapCellPosition) {
        this.f_currentPathGeographicMapCellPosition := l_currentPathGeographicMapCellPosition
    }
    getCurrentPathGeographicMapCellPosition_0() {
        return this.f_currentPathGeographicMapCellPosition
    }
    setSensorAction_1(l_sensorAction) {
        this.f_sensorAction := l_sensorAction
    }
    getSensorAction_0() {
        return this.f_sensorAction
    }
    setCurrentTargetLayerInterface_1(l_currentTargetLayerInterface) {
        this.f_currentTargetLayerInterfaceP := l_currentTargetLayerInterface
    }
    getCurrentTargetLayerInterface_0() {
        return this.f_currentTargetLayerInterfaceP
    }
    setCurrentTargetDistance_1(l_currentTargetDistance) {
        this.f_currentTargetDistance := l_currentTargetDistance
    }
    getCurrentTargetDistance_0() {
        return this.f_currentTargetDistance
    }
    getCompleteTimeDelayHelper_0() {
        return this.f_completeTimeDelayHelper
    }
    getCurrentGeographicMapCellHistory_0() {
        return this.f_currentGeographicMapCellHistoryP
    }
    setTrackingWaypoint_1(l_trackingWaypoint) {
        this.f_trackingWaypoint := l_trackingWaypoint
    }
}


