; Generated Code Do Not Modify
; package org.allbinary.game.layer.unit

class UnitWaypointBehavior2 extends UnitWaypointBehavior {
    f_logUtil := JNull
    f_unitWaypointStrings := JNull
    f_basicColorFactory := JNull
    f_layerDistanceUtil := JNull
    f_pathFindingThreadPool := JNull
    f_progressTimeDelayHelper := JNull
    f_wanderPathsList := JNull
    f_waypointPathRunnable := JNull
    f_sensorRange := 0
    f_closeRange := 0
    f_nextUnvisitedPathGeographicMapCellPosition := JNull
    f_afterNextUnvisitedPathGeographicMapCellPosition := JNull
    f_waitingOnTargetPath := false
    f_waitingOnWaypointPath := false
    f_targetWithoutCachedPathLayerInterface := JNull
    f_buildingSteeringVisitor := JNull
    static f_runningWaypointPathList := JNull
    static f_TARGET_DISTANCE := "Target Distance"
    static f_TARGET_LAYER := "Target Layer"

    static __New() {
        if (this.Prototype.__Class != "UnitWaypointBehavior2")
            return
        UnitWaypointBehavior2.f_runningWaypointPathList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    initFields_UnitWaypointBehavior2() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_unitWaypointStrings := UnitWaypointStrings.getInstance_0()
        this.f_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_layerDistanceUtil := LayerDistanceUtil.getInstance_0()
        this.f_pathFindingThreadPool := PathFindingThreadPool.getInstance_0()
        this.f_sensorRange := 0
        this.f_closeRange := 0
        this.f_nextUnvisitedPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_afterNextUnvisitedPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_targetWithoutCachedPathLayerInterface := CollidableDestroyableDamageableLayer.getNullInstance_0()
        this.f_buildingSteeringVisitor := UnitWaypointBehavior2_BuildingSteeringVisitor().jinit_UnitWaypointBehavior2_BuildingSteeringVisitor_0()
    }
    jinit_UnitWaypointBehavior2_2(l_ownerAdvancedRTSGameLayer, l_fakeWaypoint) {
        this.jinit_UnitWaypointBehavior_2(l_ownerAdvancedRTSGameLayer, l_fakeWaypoint)
        this.initFields_UnitWaypointBehavior2()
        this.f_progressTimeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(5000)
        this.f_wanderPathsList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_features := Features.getInstance_0()
        this.f_waypointPathRunnable := (J2MEUtil.isHTML_0() ? MultipassWaypointPathRunnable().jinit_MultipassWaypointPathRunnable_0() : WaypointPathRunnable().jinit_WaypointPathRunnable_0())
        return this
    }
    initRange_1(l_weaponRange) {
        super.initRange_1(l_weaponRange)
        this.f_closeRange := l_weaponRange
        this.f_sensorRange := JR.i32(l_weaponRange * 4)
        this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.initRange_3(this.f_associatedAdvancedRTSGameLayer, this.f_closeRange, this.f_sensorRange)
    }
    getNextUnvisitedPathGeographicMapCellPosition_0() {
        return this.f_nextUnvisitedPathGeographicMapCellPosition
    }
    isRunning_0() {
        if (this.f_waypointPathRunnable.isRunning_0()) {
            return true
        } else {
            return false
        }
    }
    processTick_1(l_allBinaryLayerManager) {
        if (this.f_waypointPathRunnable.isRunning_0()) {
            if ((!JR.eq(this.f_waypointPathsListP, UnitWaypointBehavior2.f_runningWaypointPathList))) {
                this.f_waypointPathRunnable.setRunning_1(false)
                if (this.f_waitingOnTargetPath) {
                    this.setTargetPath_0()
                } else if (this.f_waitingOnWaypointPath) {
                    this.setWaypointPath_1(this.f_waypointPathRunnable.getTargetLayer_0())
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1("Should not happen"))
                }
            } else {
                return
            }
        }
        this.processTargetList_0()
        if ((!this.f_waypointPathRunnable.isRunning_0())) {
            this.processWaypoint_0()
        } else {
            return
        }
        if ((!this.f_waypointPathRunnable.isRunning_0())) {
            this.processTargeting_0()
        } else {
            return
        }
        if ((!this.f_waypointPathRunnable.isRunning_0())) {
            this.teleportIfNoProgress_0()
        } else {
            return
        }
    }
    onEnemyMovement_1(l_layerInterface) {
        l_anotherTargetDistance := this.f_layerDistanceUtil.getDistance_2(this.f_associatedAdvancedRTSGameLayer, l_layerInterface)
        if ((JR.eq(l_layerInterface, this.f_currentTargetLayerInterfaceP))) {
            this.setCurrentTargetDistance_1(l_anotherTargetDistance)
        } else {
            this.processPossibleTarget_2(l_layerInterface, l_anotherTargetDistance)
        }
    }
    processPossibleTarget_2(l_layerInterface, l_anotherTargetDistance) {
        l_isShorterThanCurrentTargetDistance := (this.getCurrentTargetDistance_0() > l_anotherTargetDistance)
        l_isCurrentTargetDestroyed := ((!JR.eq(this.f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0())) && this.f_currentTargetLayerInterfaceP.isDestroyed_0())
        this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.processPossibleTarget_6(this.f_associatedAdvancedRTSGameLayer, this, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed)
        if (((this.isWaypointListEmptyOrOnlyTargets_0() && this.isInSensorRange_2(l_layerInterface, l_anotherTargetDistance)) && ((l_isShorterThanCurrentTargetDistance || l_isCurrentTargetDestroyed)))) {
            this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.processSetTarget_4(this.f_associatedAdvancedRTSGameLayer, this, l_layerInterface, l_anotherTargetDistance)
            this.setTarget_2(l_layerInterface, l_anotherTargetDistance)
        } else if ((this.isCloseRange_2(l_layerInterface, l_anotherTargetDistance) && ((l_isShorterThanCurrentTargetDistance || l_isCurrentTargetDestroyed)))) {
            this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.processPossibleTargetCloser_4(this.f_associatedAdvancedRTSGameLayer, this, l_layerInterface, l_anotherTargetDistance)
            this.setTarget_2(l_layerInterface, l_anotherTargetDistance)
        }
    }
    teleportIfNoProgress_0() {
        if ((this.isTrackingWaypoint_0() || this.f_associatedAdvancedRTSGameLayer.getParentLayer_0().isDestroyed_0())) {
            if ((this.f_progressTimeDelayHelper.isTimeTNT_0() && (!JR.eq(this.f_nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))) {
                this.f_associatedAdvancedRTSGameLayer.teleportTo_1(this.f_nextUnvisitedPathGeographicMapCellPosition)
            }
            if (this.getCompleteTimeDelayHelper_0().isTimeTNT_0()) {
                l_geographicMapCellPosition := this.f_currentGeographicMapCellHistoryP.getTracked_0().get_1(JR.i32(this.f_currentGeographicMapCellHistoryP.getSize_0() - 1))
                this.f_associatedAdvancedRTSGameLayer.teleportTo_1(l_geographicMapCellPosition)
            }
        }
    }
    setTarget_2(l_layerInterface, l_anotherTargetDistance) {
        this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.setTarget_4(this.f_associatedAdvancedRTSGameLayer, this, l_layerInterface, l_anotherTargetDistance)
        this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_TARGET, BasicColorFactory.getInstance_0().f_GREEN)
        this.f_associatedAdvancedRTSGameLayer.setLoad_1(0)
        this.setCurrentTargetDistance_1(l_anotherTargetDistance)
        this.setCurrentTargetLayerInterface_1(l_layerInterface)
        this.setTrackingWaypoint_1(false)
        this.f_targetList.clear_0()
        if (((!this.isCloseRange_2(l_layerInterface, l_anotherTargetDistance)) && this.canInsertWaypoint_2(0, this.f_currentTargetLayerInterfaceP))) {
            l_geographicMapCellPosition := this.f_associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
            l_pathFindingLayerInterface := (this.f_currentTargetLayerInterfaceP)
            l_waypoint := l_pathFindingLayerInterface.getWaypointBehavior_0().getWaypoint_0()
            l_list := l_waypoint.getPathsListFromCacheOnly_1(l_geographicMapCellPosition)
            this.setWaypointPathsList_1(l_list)
            if ((this.f_waypointPathsListP == JNull)) {
                this.f_targetWithoutCachedPathLayerInterface := this.f_currentTargetLayerInterfaceP
            } else if ((this.f_waypointPathsListP.size_0() != 0)) {
                this.setTargetPath_0()
            }
        }
    }
    setTargetPath_0() {
        if ((!JR.eq(this.f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            if (this.f_currentTargetLayerInterfaceP.isDestroyed_0()) {
                this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.setTargetPath_1(this.f_associatedAdvancedRTSGameLayer)
                this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_KILL, this.f_basicColorFactory.f_ORANGE)
                this.clearTarget_0()
                return
            }
            if ((JR.eq(this.f_currentTargetLayerInterfaceP, this.f_waypointPathRunnable.getTargetLayer_0()))) {
                this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.setTargetPathIgnoreNewPath_2(this.f_associatedAdvancedRTSGameLayer, this)
                this.insertWaypoint_2(0, this.f_currentTargetLayerInterfaceP)
                this.setRandomGeographicMapCellHistory_1(this.f_waypointPathsListP)
            }
        }
    }
    setGeographicMapCellHistoryPath_1(l_geographicMapCellPositionBasicArrayList) {
        this.setCurrentPathGeographicMapCellPosition_1(SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        this.f_nextUnvisitedPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        super.setGeographicMapCellHistoryPath_1(l_geographicMapCellPositionBasicArrayList)
    }
    processWaypoint_0() {
        l_size := this.f_targetList.size_0()
        if ((l_size > 0)) {
            l_targetLayer := this.f_targetList.get_1(0)
            this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.processWaypoint_4(this.f_associatedAdvancedRTSGameLayer, this, l_targetLayer, l_size)
            if (l_targetLayer.isDestroyed_0()) {
                this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_WAYPOINT_DESTROYED_SHORT, this.f_basicColorFactory.f_YELLOW)
                this.removeWaypoint_2(l_targetLayer, this.f_unitWaypointStrings.f_WAYPOINT_DESTROYED)
            } else {
                l_geographicMapCellPosition := this.f_associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
                if (this.isTrackingWaypoint_0()) {
                    this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.processWaypointTracked_2(this.f_associatedAdvancedRTSGameLayer, this)
                    if (this.visitIfAtMidPoint_1(l_geographicMapCellPosition)) {
                        this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.processWaypointTrackedVisit_2(this.f_associatedAdvancedRTSGameLayer, l_geographicMapCellPosition)
                    }
                    if ((this.f_currentGeographicMapCellHistoryP.isAllVisited2_0() && (!JR.eq(this.f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0())))) {
                        l_oldWaypointLayer := this.f_currentTargetLayerInterfaceP
                        l_oldWaypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(this.f_associatedAdvancedRTSGameLayer)
                        this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_ALL_VISITED_SHORT, this.f_basicColorFactory.f_GREEN)
                        this.removeWaypoint_2(this.f_currentTargetLayerInterfaceP, this.f_unitWaypointStrings.f_ALL_VISITED)
                    }
                } else if (((this.f_currentTargetLayerInterfaceP == JNull) || this.f_waypointOverridesAttacking)) {
                    l_list := l_targetLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListFromCacheOnly_1(l_geographicMapCellPosition)
                    this.setWaypointPathsList_1(l_list)
                    if ((this.f_waypointPathsListP == JNull)) {
                        this.f_waitingOnWaypointPath := true
                        this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_THINKING, this.f_basicColorFactory.f_GREEN)
                        this.runWaypointPathTask_1(l_targetLayer)
                        return
                    }
                    this.setWaypointPath_1(l_targetLayer)
                }
            }
        }
    }
    wander_0() {
        if (this.f_currentGeographicMapCellHistoryP.isAllVisited2_0()) {
            this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.wander_1(this.f_associatedAdvancedRTSGameLayer)
            this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_WANDERING, this.f_basicColorFactory.f_RED)
            this.f_wanderPathsList.clear_0()
            this.f_wanderPathsList.add_1(this.f_associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList_0())
            this.setRandomGeographicMapCellHistory_1(this.f_wanderPathsList)
        }
        this.visitIfAtMidPoint_1(this.getCurrentPathGeographicMapCellPosition_0())
        this.updateCurrentPathGeographicMapCellPosition_0()
        this.f_associatedAdvancedRTSGameLayer.trackTo_1(this.f_unitWaypointStrings.f_NEXT_PATH_NODE)
    }
    visitIfAtMidPoint_1(l_geographicMapCellPosition) {
        l_unitLayer := this.f_associatedAdvancedRTSGameLayer
        if (((!JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (JR.eq(this.f_nextUnvisitedPathGeographicMapCellPosition, l_geographicMapCellPosition)))) {
            l_point := l_geographicMapCellPosition.getMidPoint_0()
            l_afterNextPoint := this.f_afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint_0()
            l_beyondMidPoint := true
            if ((l_geographicMapCellPosition.getColumn_0() == this.f_afterNextUnvisitedPathGeographicMapCellPosition.getColumn_0())) {
            } else if ((l_point.getX_0() < l_afterNextPoint.getX_0())) {
                if ((JR.i32(l_unitLayer.getXP_0() + l_unitLayer.getHalfWidth_0()) < l_point.getX_0())) {
                    l_beyondMidPoint := false
                }
            } else {
                if ((JR.i32(l_unitLayer.getXP_0() + l_unitLayer.getHalfWidth_0()) > l_point.getX_0())) {
                    l_beyondMidPoint := false
                }
            }
            if ((l_geographicMapCellPosition.getRow_0() == this.f_afterNextUnvisitedPathGeographicMapCellPosition.getRow_0())) {
            } else if ((l_point.getY_0() < l_afterNextPoint.getY_0())) {
                if ((JR.i32(l_unitLayer.getYP_0() + l_unitLayer.getHalfHeight_0()) < l_point.getY_0())) {
                    l_beyondMidPoint := false
                }
            } else {
                if ((JR.i32(l_unitLayer.getYP_0() + l_unitLayer.getHalfHeight_0()) > l_point.getY_0())) {
                    l_beyondMidPoint := false
                }
            }
            if (l_beyondMidPoint) {
                return this.f_currentGeographicMapCellHistoryP.visit_1(l_geographicMapCellPosition)
            }
        }
        return false
    }
    processTargetList_0() {
        this.f_targetWithoutCachedPathLayerInterface := CollidableDestroyableDamageableLayer.getNullInstance_0()
        l_index := JR.i32(this.getPossibleTargetList_0().size_0() - 1)
        jforN88532 := true
        while ((jforN88532 ? (jforN88532 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_layerInterface := this.getPossibleTargetList_0().get_1(l_index)
            if (l_layerInterface.isDestroyed_0()) {
                this.getPossibleTargetList_0().remove_1(l_layerInterface)
            } else {
                this.onEnemyMovement_1(l_layerInterface)
            }
        }
        if ((!JR.eq(this.f_targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            this.f_waitingOnTargetPath := true
            this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_THINKING_ABOUT_TARGET, this.f_basicColorFactory.f_GREEN)
            this.runWaypointPathTask_1(this.f_currentTargetLayerInterfaceP)
        }
        this.getPossibleTargetList_0().clear_0()
    }
    processTargeting_0() {
        if (((!JR.eq(this.f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0())) && ((this.isInSensorRange_2(this.f_currentTargetLayerInterfaceP, this.getCurrentTargetDistance_0()) || this.isTrackingWaypoint_0())))) {
            if (this.f_currentTargetLayerInterfaceP.isDestroyed_0()) {
                this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.targetDestroyed_1(this.f_associatedAdvancedRTSGameLayer)
                this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_KILL, this.f_basicColorFactory.f_ORANGE)
                this.clearTarget_0()
                return
            }
            l_dx := 0
            l_dy := 0
            if (this.isTrackingWaypoint_0()) {
                this.updateCurrentPathGeographicMapCellPosition_0()
                l_point := this.f_nextUnvisitedPathGeographicMapCellPosition.getMidPoint_0()
                l_dx := JR.i32(JR.i32(this.f_associatedAdvancedRTSGameLayer.getXP_0() + this.f_associatedAdvancedRTSGameLayer.getHalfWidth_0()) - l_point.getX_0())
                l_dy := JR.i32(JR.i32(this.f_associatedAdvancedRTSGameLayer.getYP_0() + this.f_associatedAdvancedRTSGameLayer.getHalfHeight_0()) - l_point.getY_0())
                this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.processTargeting_3(this.f_associatedAdvancedRTSGameLayer, l_dx, l_dy)
            } else {
                this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.processTargetingNonWayPoint_3(this.f_associatedAdvancedRTSGameLayer, l_dx, l_dy)
                l_dx := JR.i32((JR.i32(this.f_associatedAdvancedRTSGameLayer.getXP_0() + this.f_associatedAdvancedRTSGameLayer.getHalfWidth_0())) - (JR.i32(this.f_currentTargetLayerInterfaceP.getXP_0() + this.f_currentTargetLayerInterfaceP.getHalfWidth_0())))
                l_dy := JR.i32((JR.i32(this.f_associatedAdvancedRTSGameLayer.getYP_0() + this.f_associatedAdvancedRTSGameLayer.getHalfHeight_0())) - (JR.i32(this.f_currentTargetLayerInterfaceP.getYP_0() + this.f_currentTargetLayerInterfaceP.getHalfHeight_0())))
            }
            this.f_associatedAdvancedRTSGameLayer.trackToDXY_2(l_dx, l_dy)
        } else {
            if (this.f_associatedAdvancedRTSGameLayer.getParentLayer_0().isDestroyed_0()) {
                this.wander_0()
            } else {
                if (this.f_associatedAdvancedRTSGameLayer.f_showMoreCaptionStates) {
                    this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_STOP, this.f_basicColorFactory.f_YELLOW)
                }
                this.f_associatedAdvancedRTSGameLayer.allStop_0()
            }
        }
    }
    updateCurrentPathGeographicMapCellPosition_0() {
        this.setLastPathGeographicMapCellPosition_1(this.getCurrentPathGeographicMapCellPosition_0())
        this.setCurrentPathGeographicMapCellPosition_1(this.f_nextUnvisitedPathGeographicMapCellPosition)
        this.f_nextUnvisitedPathGeographicMapCellPosition := this.f_currentGeographicMapCellHistoryP.getFirstUnvisited_0()
        this.f_afterNextUnvisitedPathGeographicMapCellPosition := this.f_currentGeographicMapCellHistoryP.getAfterIfNotLast_1(this.f_nextUnvisitedPathGeographicMapCellPosition)
        if ((!JR.eq(this.getCurrentPathGeographicMapCellPosition_0(), this.f_nextUnvisitedPathGeographicMapCellPosition))) {
            this.f_progressTimeDelayHelper.setStartTimeTNT_0()
        }
    }
    setWaypointPath_1(l_waypointLayer) {
        if ((this.f_waypointPathsListP.size_0() != 0)) {
            this.setCurrentTargetLayerInterface_1(l_waypointLayer)
            l_MAX := JInteger.f_MAX_VALUE
            this.setCurrentTargetDistance_1(l_MAX)
            this.setRandomGeographicMapCellHistory_1(this.f_waypointPathsListP)
        } else {
            l_waypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(this.f_associatedAdvancedRTSGameLayer)
            this.f_associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.f_unitWaypointStrings.f_ALREADY_THERE_SHORT, this.f_basicColorFactory.f_YELLOW)
            this.removeWaypoint_2(l_waypointLayer, this.f_unitWaypointStrings.f_ALREADY_THERE)
        }
    }
    runWaypointPathTask_1(l_waypointLayer) {
        this.setWaypointPathsList_1(UnitWaypointBehavior2.f_runningWaypointPathList)
        if (this.f_waypointPathRunnable.isRunning_0()) {
            throw JR.throwable(Exception().jinit_Exception_1("Should never be running here"))
        }
        this.f_waypointPathRunnable.setRunning_1(true)
        this.f_waypointPathRunnable.setUnitLayer_1(this.f_associatedAdvancedRTSGameLayer)
        this.f_waypointPathRunnable.setTargetLayer_1(l_waypointLayer)
        this.f_pathFindingThreadPool.runTask_1(this.f_waypointPathRunnable)
    }
    removeWaypoint_2(l_waypointLayer, l_reason) {
        this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.removeWaypoint_4(this.f_associatedAdvancedRTSGameLayer, this, l_waypointLayer, l_reason)
        this.f_targetList.remove_1(l_waypointLayer)
        this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.removeWaypointList_3(this.f_associatedAdvancedRTSGameLayer, this, this.f_targetList)
        if ((JR.eq(this.f_currentTargetLayerInterfaceP, l_waypointLayer))) {
            this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.removeWaypointClear_1(this.f_associatedAdvancedRTSGameLayer)
            this.clearTarget_0()
        }
    }
    clearTarget_0() {
        this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.clearTarget_1(this.f_associatedAdvancedRTSGameLayer)
        this.setCurrentTargetLayerInterface_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
        this.setTrackingWaypoint_1(false)
        l_MAX := JInteger.f_MAX_VALUE
        this.setCurrentTargetDistance_1(l_MAX)
        TrackingEventHandler.getInstance_0().fireEvent_1(this.f_associatedAdvancedRTSGameLayer.getTrackingEvent_0())
    }
    isWaypointListEmptyOrOnlyTargets_0() {
        l_list := this.f_targetList
        if ((l_list.size_0() == 0)) {
            return true
        }
        l_index := JR.i32(l_list.size_0() - 1)
        jforN91959 := true
        while ((jforN91959 ? (jforN91959 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_layerInterface := l_list.get_1(l_index)
            if (l_layerInterface.isWaypointListEmptyOrOnlyTargets_0()) {
                return false
            }
        }
        return true
    }
    isCloseRange_2(l_layerInterface, l_targetDistance) {
        return (l_targetDistance < JR.i32(this.f_closeRange + l_layerInterface.getHalfHeight_0()))
    }
    isInSensorRange_2(l_layerInterface, l_targetDistance) {
        return (l_targetDistance < JR.i32(this.f_sensorRange + l_layerInterface.getHalfHeight_0()))
    }
    getCurrentTargetingStateString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        if ((!JR.eq(this.f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            l_stringBuffer.append_1(UnitWaypointBehavior2.f_TARGET_LAYER)
            l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
            l_stringBuffer.append_1(this.f_currentTargetLayerInterfaceP.getName_0())
            l_stringBuffer.append_1(" with ")
            l_stringBuffer.append_1(UnitWaypointBehavior2.f_TARGET_DISTANCE)
            l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
            l_stringBuffer.appendint_1(this.getCurrentTargetDistance_0())
        }
        return l_stringBuffer.toString_0()
    }
    addWaypointFromUser_1(l_advancedRTSGameLayer) {
        if (l_advancedRTSGameLayer.isDestroyed_0()) {
            throw JR.throwable(Exception().jinit_Exception_1(("Trying to add a dead: " . JR.str(l_advancedRTSGameLayer))))
        }
        this.f_associatedAdvancedRTSGameLayer.f_waypoint2LogHelperP.addWaypointFromUser_2(this.f_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer)
        this.f_targetList.clear_0()
        this.f_targetList.add_1(l_advancedRTSGameLayer)
        this.clearTarget_0()
    }
    addBuildingChase_2(l_allbinaryLayer, l_cellPosition) {
        if ((!this.f_buildingSteeringVisitor.getList_0().contains_1(l_allbinaryLayer))) {
            this.f_buildingSteeringVisitor.getList_0().add_1(l_allbinaryLayer)
            this.f_buildingSteeringVisitor.getPositionList_0().add_1(l_cellPosition)
        }
        if ((!this.getSteeringVisitorList_0().contains_1(this.f_buildingSteeringVisitor))) {
            this.getSteeringVisitorList_0().add_1(this.f_buildingSteeringVisitor)
        }
    }
    buildingChase_2(l_allbinaryLayer, l_cellPosition) {
        return this.f_associatedAdvancedRTSGameLayer.buildingChase_2(l_allbinaryLayer, l_cellPosition)
    }
}

class UnitWaypointBehavior2_BuildingSteeringVisitor extends SteeringVisitor {
    f_positionList := JNull

    initFields_UnitWaypointBehavior2_BuildingSteeringVisitor() {
            this.f_positionList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_UnitWaypointBehavior2_BuildingSteeringVisitor_0() {
        this.jinit_SteeringVisitor_0()
        this.initFields_UnitWaypointBehavior2_BuildingSteeringVisitor()
        return this
    }
        visit_1(l_anyType) {
            l_logUtil := LogUtil.getInstance_0()
            try {
                if ((this.getList_0().size_0() > 0)) {
                    l_allbinaryLayer := this.getList_0().get_1(0)
                    l_cellPosition := this.getPositionList_0().get_1(0)
                    l_clear := this.buildingChase_2(l_allbinaryLayer, l_cellPosition)
                    if (l_clear) {
                        this.getList_0().clear_0()
                        this.f_positionList.clear_0()
                        return NullUtil.getInstance_0().f_NULL_OBJECT
                    }
                    return BooleanFactory.getInstance_0().f_FALSE
                }
                return NullUtil.getInstance_0().f_NULL_OBJECT
            } catch Any as jcaughtN93358e {
                jcaughtN93358 := JR.caught(jcaughtN93358e)
                if (JR.instanceOf(jcaughtN93358, "Exception")) {
                    l_e := jcaughtN93358
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "visit", l_e)
                return NullUtil.getInstance_0().f_NULL_OBJECT
                } else {
                    throw jcaughtN93358
                }
            }
        }
        getPositionList_0() {
            return this.f_positionList
        }
}


