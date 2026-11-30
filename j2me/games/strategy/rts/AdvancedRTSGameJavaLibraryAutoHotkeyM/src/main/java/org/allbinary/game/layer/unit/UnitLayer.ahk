; Generated Code Do Not Modify
; package org.allbinary.game.layer.unit

class UnitLayer extends AdvancedRTSGameLayer {
    static jinterfaces := " BuildingEventListenerInterface TrackingEventListenerInterface "
    f_basicColorFactory := JNull
    f_groupCommonFactory := JNull
    f_layerPartialCellPositionsUtil := JNull
    f_layerDistanceUtil := JNull
    f_angleFactory := JNull
    f_cellPositionFactory := JNull
    f_maxResourceLoad := 0
    f_vehicleProperties := JNull
    f_accelerationBasicDecimal := JNull
    f_decelerationBasicDecimal := JNull
    f_trackingEvent := JNull
    f_damageFloaters := JNull
    f_damageFloatersPaintableInterface := JNull
    f_healthBar := JNull
    f_moveSoundInterface := JNull
    f_initResourceAnimation := JNull
    f_resourceAnimation := JNull
    f_initPathAnimation := JNull
    f_pathAnimation := JNull
    f_captionAnimationHelper := JNull
    f_decalAnimation := JNull
    f_waypointLayerInterfaceFactoryInterface := JNull
    f_resourceLoad := 0
    f_weaponRange := 0
    f_rtsLogHelper := JNull
    f_rotationAnimationInterfaceP := JNull
    f_movementAngle := JNull
    f_steeringInsideGeographicMapCellPosition := JNull
    f_sensorGeographicMapCellPositionList := JNull
    f_CAPITAL_EVENT := JNull
    static f_partialPositionList := JNull
    static f_SENSOR_RANGE_MULTIPLIER := 6
    static f_MOVE := "Moving"

    static __New() {
        if (this.Prototype.__Class != "UnitLayer")
            return
        UnitLayer.f_partialPositionList := BasicArrayListS().jinit_BasicArrayListS_1(4)
    }

    initFields_UnitLayer() {
        this.f_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_groupCommonFactory := GroupCommonFactory.getInstance_0()
        this.f_layerPartialCellPositionsUtil := LayerPartialCellPositionsUtil.getInstance_0()
        this.f_layerDistanceUtil := LayerDistanceUtil.getInstance_0()
        this.f_angleFactory := AngleFactory.getInstance_0()
        this.f_cellPositionFactory := CellPositionFactory.getInstance_0()
        this.f_accelerationBasicDecimal := BasicDecimal().jinit_BasicDecimal_1(1600)
        this.f_decelerationBasicDecimal := BasicDecimal().jinit_BasicDecimal_1(JR.i32(-(1000)))
        this.f_resourceAnimation := NullIndexedAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        this.f_pathAnimation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        this.f_captionAnimationHelper := CaptionAnimationHelper().jinit_CaptionAnimationHelper_5(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(LayerCaptionResources.getInstance_0().f_RESOURCE).getInstance_1(0), JR.i32(-(23)), JR.i32(-(25)), 6, 0)
        this.f_resourceLoad := 0
        this.f_rtsLogHelper := RTSLayerLogHelper.getInstance_0()
        this.f_movementAngle := this.f_angleFactory.f_NOT_ANGLE
        this.f_steeringInsideGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_sensorGeographicMapCellPositionList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_CAPITAL_EVENT := CapitalEvent().jinit_CapitalEvent_1(this)
    }
    jinit_UnitLayer_25(l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_vehicleProperties, l_healthInterface, l_maxResourceLoad, l_moveSoundInterface, l_waypointLayerInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_decalAnimationInterfaceFactoryInterface, l_resourceAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_direction, l_x, l_y, l_z, l_viewPosition) {
        this.jinit_AdvancedRTSGameLayer_18(l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, WaypointRTSFormInput().jinit_WaypointRTSFormInput_2(l_groupInterface, true), l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition)
        this.initFields_UnitLayer()
        this.setCollidableInferface_1(CollidableUnitBehavior().jinit_CollidableUnitBehavior_1(true))
        this.f_waypointLayerInterfaceFactoryInterface := l_waypointLayerInterfaceFactoryInterface
        this.f_maxResourceLoad := l_maxResourceLoad.shortValue_0()
        this.f_moveSoundInterface := l_moveSoundInterface
        if (Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().f_DAMAGE_FLOATERS)) {
            this.f_damageFloaters := PtsDamageFloaters().jinit_PtsDamageFloaters_1(this)
            this.f_damageFloatersPaintableInterface := this.f_damageFloaters
        } else {
            this.f_damageFloatersPaintableInterface := NullPaintable.getInstance_0()
            this.f_damageFloaters := DamageFloaters().jinit_DamageFloaters_0()
        }
        if (Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().f_HEALTH_BARS)) {
            this.f_healthBar := HealthBar().jinit_HealthBar_4(this, this.getHealthInterface_0(), HealthBarTwodAnimation().jinit_HealthBarTwodAnimation_2(this, BasicHudFactory.getInstance_0().f_BOTTOMLEFT), JR.i32(-(1)))
        } else {
            this.f_healthBar := NullPaintable.getInstance_0()
        }
        this.f_decalAnimation := l_decalAnimationInterfaceFactoryInterface.getInstance_1(0)
        this.f_initResourceAnimation := l_resourceAnimationInterfaceFactoryInterface.getInstance_1(0)
        this.f_initResourceAnimation.setFrameByDirection_1(l_direction)
        this.f_decalAnimation.setFrameByDirection_1(l_direction)
        this.f_rotationAnimationInterfaceP := this.f_indexedButShouldBeRotationAnimationInterface
        this.f_rotationAnimationInterfaceP.setFrameByDirection_1(l_direction)
        this.setMaxLevel_1(12)
        this.f_vehicleProperties := l_vehicleProperties
        this.f_trackingEvent := TrackingEvent().jinit_TrackingEvent_1(this)
        this.f_initPathAnimation := PathAnimation().jinit_PathAnimation_2(this, LinePathRelativeAnimation.getInstance_0())
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        this.f_initPathAnimation.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
    }
    updateWaypointBehavior_1(l_geographicMapInterface) {
        l_hashtable := StdUtil.getInstance_0().createHashtable_0()
        l_hashtable.put_2(this.f_groupCommonFactory.f_ID, this.getGroupInterface_0())
        l_hashtable.put_2(Layer.f_ID, this)
        l_hashtable.put_2(AllBinaryGameLayerManager.f_ID, this.f_allBinaryGameLayerManagerP)
        this.setWaypointBehavior_1(UnitWaypointBehavior2().jinit_UnitWaypointBehavior2_2(this, this.f_waypointLayerInterfaceFactoryInterface.getNextInstance_4(l_hashtable, this.f_x, this.f_y, this.f_z)))
        l_features := Features.getInstance_0()
        l_waypoint := (J2MEUtil.isHTML_0() ? MultipassNoCacheWaypoint().jinit_MultipassNoCacheWaypoint_2(this, AttackSound.getInstance_0()) : NoCacheWaypoint().jinit_NoCacheWaypoint_2(this, AttackSound.getInstance_0()))
        this.getWaypointBehavior_0().setWaypoint_1(l_waypoint)
        super.updateWaypointBehavior_1(l_geographicMapInterface)
        this.initRangeHack_0()
    }
    construct_1(l_rtsPlayerLayerInterface) {
        super.construct_1(l_rtsPlayerLayerInterface)
        TrackingEventHandler.getInstance_0().addListenerInterface_1(this)
        WaypointEventHandlerFactory.getInstance_1(this.getGroupInterface_0()[1]).addListenerInterface_1(this.getUnitWaypointBehavior_0())
        BuildingEventHandler.getInstance_0().addListenerInterface_1(this)
        this.getUnitWaypointBehavior_0().setCurrentPathGeographicMapCellPosition_1(this.getCurrentGeographicMapCellPosition_0())
        this.updateSensorGeographicMapCellPositionList_0()
        this.getUnitWaypointBehavior_0().setLastPathGeographicMapCellPosition_1(this.getUnitWaypointBehavior_0().getCurrentPathGeographicMapCellPosition_0())
    }
    updateSensorGeographicMapCellPositionList_0() {
        if (VisibleCellPositionsSingleton.getInstance_0().shouldProcess_0()) {
            l_currentGeographicMapCellPosition := this.getCurrentGeographicMapCellPosition_0()
            this.f_sensorGeographicMapCellPositionList.clear_0()
            this.f_sensorGeographicMapCellPositionList.add_1(l_currentGeographicMapCellPosition)
            l_sensorRange := JR.i32(this.f_weaponRange * UnitLayer.f_SENSOR_RANGE_MULTIPLIER)
            l_geographicMapCompositeInterface := this.f_allBinaryGameLayerManagerP
            l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
            l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
            l_totalCells := JR.idiv((JR.idiv(l_sensorRange, l_tiledLayer.getCellHeight_0())), 2)
            l_geographicMapCellPositionFactory := l_geographicMapInterface.getGeographicMapCellPositionFactory_0()
            l_column := l_currentGeographicMapCellPosition.getColumn_0()
            l_row := l_currentGeographicMapCellPosition.getRow_0()
            l_lastColumn := JR.i32(l_column + l_totalCells)
            l_lastRow := JR.i32(l_row + l_totalCells)
            if ((l_lastColumn > l_tiledLayer.getColumns_0())) {
                l_lastColumn := l_tiledLayer.getColumns_0()
            }
            if ((l_lastRow > l_tiledLayer.getRows_0())) {
                l_lastRow := l_tiledLayer.getRows_0()
            }
            l_firstColumn := JR.i32(l_column - l_totalCells)
            l_firstRow := JR.i32(l_row - l_totalCells)
            if ((l_firstColumn < 0)) {
                l_firstColumn := 0
            }
            if ((l_firstRow < 0)) {
                l_firstRow := 0
            }
            l_index := JR.i32(l_lastColumn - 1)
            jforN105293 := true
            while ((jforN105293 ? (jforN105293 := false, true) : (l_index--, true)) && ((l_index >= l_firstColumn))) {
                l_index2 := JR.i32(l_lastRow - 1)
                jforN105301 := true
                while ((jforN105301 ? (jforN105301 := false, true) : (l_index2--, true)) && ((l_index2 >= l_firstRow))) {
                    l_geographicMapCellPosition := l_geographicMapCellPositionFactory.getAt_2(l_index, l_index2)
                    if ((!this.f_sensorGeographicMapCellPositionList.contains_1(l_geographicMapCellPosition))) {
                        this.f_sensorGeographicMapCellPositionList.add_1(l_geographicMapCellPosition)
                    }
                }
            }
        }
    }
    getSensorGeographicMapCellPositionList_0() {
        return this.f_sensorGeographicMapCellPositionList
    }
    select_0() {
        this.f_pathAnimation := this.f_initPathAnimation
        super.select_0()
    }
    deselect_0() {
        this.f_pathAnimation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        super.deselect_0()
    }
    setSelected_1(l_selected) {
        super.setSelected_1(l_selected)
        if (l_selected) {
            if (this.f_debug) {
                this.f_rtsLogHelper := RTSLayerSelectedLogHelper.getInstance_0()
            }
            this.f_rtsLayer2LogHelper := RTSLayer2SelectedLogHelper.getInstance_0()
        } else {
            if (this.f_debug) {
                this.f_rtsLogHelper := RTSLayerLogHelper.getInstance_0()
            }
            this.f_rtsLayer2LogHelper := RTSLayer2LogHelper.getInstance_0()
        }
    }
    setClosestGeographicMapCellHistory_1(l_pathsList) {
        this.f_rtsLogHelper.setClosestGeographicMapCellHistory_2(this, l_pathsList)
        l_closestIndex := JR.i32(-(1))
        l_shortestDistance := JInteger.f_MAX_VALUE
        l_currentDistance := JInteger.f_MAX_VALUE
        l_index := JR.i32(l_pathsList.size_0() - 1)
        jforN106332 := true
        while ((jforN106332 ? (jforN106332 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_geographicMapCellPositionBasicArrayList := l_pathsList.get_1(l_index)
            l_geographicMapCellPosition := l_geographicMapCellPositionBasicArrayList.get_1(JR.i32(l_geographicMapCellPositionBasicArrayList.size_0() - 1))
            l_currentDistance := this.f_layerDistanceUtil.getDistanceAt_2(this, l_geographicMapCellPosition.getMidPoint_0())
            if ((l_currentDistance < l_shortestDistance)) {
                l_shortestDistance := l_currentDistance
                l_closestIndex := l_index
            }
        }
        if ((l_closestIndex >= 0)) {
            l_geographicMapCellPositionBasicArrayList := l_pathsList.get_1(l_closestIndex)
            l_geographicMapCellPosition := l_geographicMapCellPositionBasicArrayList.get_1(0)
            this.teleportTo_1(l_geographicMapCellPosition)
        }
    }
    init_2(l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList) {
        l_geographicMapCellHistory.trackAll_1(l_geographicMapCellPositionBasicArrayList)
    }
    onMovement_1(l_trackingEvent) {
        try {
            l_layerInterface := l_trackingEvent.getLayerInterface_0()
            if ((!JR.eq(l_layerInterface.getGroupInterface_0()[1], this.getGroupInterface_0()[1]))) {
                this.getUnitWaypointBehavior_0().getPossibleTargetList_0().add_1(l_layerInterface)
                l_layerInterface.onMovementFound_1(this.getTrackingEvent_0())
            }
        } catch Any as jcaughtN107131e {
            jcaughtN107131 := JR.caught(jcaughtN107131e)
            if (JR.instanceOf(jcaughtN107131, "Exception")) {
                l_e := jcaughtN107131
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onMovement", l_e)
            } else {
                throw jcaughtN107131
            }
        }
    }
    onMovementFound_1(l_trackingEvent) {
        l_layerInterface := l_trackingEvent.getLayerInterface_0()
        if ((!JR.eq(l_layerInterface.getGroupInterface_0()[1], this.getGroupInterface_0()[1]))) {
            this.getUnitWaypointBehavior_0().getPossibleTargetList_0().add_1(l_layerInterface)
        }
    }
    initRangeHack_0() {
        l_basicWeaponPart := this.getPartInterfaceArray_0()[1]
        l_weaponProperties := l_basicWeaponPart.getWeaponProperties_0()
        this.f_weaponRange := l_weaponProperties.getRange_0()
        this.f_initRangeAnimation := AdjustedCircleAnimation.createW_4(this.f_weaponRange, this.f_weaponRange, this.getWidth_0(), this.f_basicColorFactory.f_GREEN)
        l_sensorRange := JR.i32(this.f_weaponRange * UnitLayer.f_SENSOR_RANGE_MULTIPLIER)
        this.f_initSensorRangeAnimation := AdjustedCircleAnimation.createW_4(l_sensorRange, l_sensorRange, this.getWidth_0(), this.f_basicColorFactory.f_RED)
        this.getUnitWaypointBehavior_0().initRange_1(this.f_weaponRange)
        this.f_fireTimeHelper.f_delay := (JR.i32(l_weaponProperties.getReloadTime_0()))
    }
    processBuiltTick_1(l_allBinaryLayerManager) {
        if ((!this.getHealthInterface_0().isAlive_0())) {
            if (this.isReadyForExplosion_0()) {
                l_currentFrame := this.f_destroyAnimationInterface.getFrame_0()
                l_size := (this.f_destroyAnimationInterface.getSize_0() - 1)
                if ((l_currentFrame == l_size)) {
                    if ((!this.getHealthInterface_0().isAlive_0())) {
                        this.setDestroyed_1(true)
                    }
                } else {
                    this.f_destroyAnimationInterface.nextFrame_0()
                }
            } else {
                this.setAnimationInterface_1(this.f_destroyAnimationInterface)
                SecondaryPlayerQueueFactory.getInstance_0().add_1(ExplosionBasicSound.getInstance_0())
                this.f_shakeListener.onSmallShakeEvent_0()
                this.f_vibration.vibrate_3(this.f_duration, 0, 0)
                this.setReadyForExplosion_1(true)
            }
        } else {
            super.processBuiltTick_1(l_allBinaryLayerManager)
        }
        this.f_captionAnimationHelper.tick_0()
        this.getUnitWaypointBehavior_0().processTick_1(l_allBinaryLayerManager)
    }
    teleportTo_1(l_geographicMapCellPosition) {
        l_point := l_geographicMapCellPosition.getMidPoint_0()
        this.setPosition_3(JR.i32(l_point.getX_0() - this.getHalfWidth_0()), JR.i32(l_point.getY_0() - this.getHalfHeight_0()), this.f_z)
    }
    getCurrentGeographicMapCellPosition_0() {
        l_geographicMapCompositeInterface := this.f_allBinaryGameLayerManagerP
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        l_geographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXY_2((this.f_x + this.getHalfWidth_0()), (this.f_y + this.getHalfHeight_0()))
        l_raceTrackGeographicMap := l_geographicMapInterface
        if ((!l_raceTrackGeographicMap.isValid_1(l_geographicMapCellPosition))) {
            throw JR.throwable(Exception().jinit_Exception_1(("Position is not really on the map: " . JR.str(l_geographicMapCellPosition))))
        }
        return l_geographicMapCellPosition
    }
    fire_2(l_layerManager, l_gameKeyEvent) {
        if (this.f_fireTimeHelper.isTimeTNT_0()) {
            this.fireAll_1(l_layerManager)
        } else {
            this.reload_0()
        }
    }
    left_0() {
        this.f_initResourceAnimation.previousRotation_0()
        this.f_decalAnimation.previousRotation_0()
        this.f_rotationAnimationInterfaceP.previousRotation_0()
    }
    right_0() {
        this.f_initResourceAnimation.nextRotation_0()
        this.f_decalAnimation.nextRotation_0()
        this.f_rotationAnimationInterfaceP.nextRotation_0()
    }
    down_0() {
        l_velocityProperties := this.getVehicleProperties_0().getVelocityProperties_0()
        if ((!l_velocityProperties.isOverXYMaxForwardVelocity_0())) {
            this.accelerate_1(this.f_decelerationBasicDecimal)
        }
    }
    up_0() {
        l_velocityProperties := this.getVehicleProperties_0().getVelocityProperties_0()
        if ((!l_velocityProperties.isOverXYMaxForwardVelocity_0())) {
            this.accelerate_1(this.f_accelerationBasicDecimal)
        }
    }
    initInputProcessors_0() {
        this.f_inputProcessorArray[Canvas.f_RIGHT + 1] := SpecialRightGameInputProcessor().jinit_SpecialRightGameInputProcessor_1(this)
        this.f_inputProcessorArray[Canvas.f_LEFT + 1] := SpecialLeftGameInputProcessor().jinit_SpecialLeftGameInputProcessor_1(this)
        this.f_inputProcessorArray[Canvas.f_KEY_NUM0 + 1] := SpecialFireGameInputProcessor().jinit_SpecialFireGameInputProcessor_1(this)
        this.f_inputProcessorArray[Canvas.f_KEY_POUND + 1] := this.f_inputProcessorArray[Canvas.f_KEY_NUM0 + 1]
        this.f_inputProcessorArray[Canvas.f_DOWN + 1] := SpecialDownGameInputProcessor().jinit_SpecialDownGameInputProcessor_1(this)
        this.f_inputProcessorArray[Canvas.f_UP + 1] := SpecialUpGameInputProcessor().jinit_SpecialUpGameInputProcessor_1(this)
        super.initInputProcessors_0()
    }
    processInput_1(l_layerManager) {
        l_list := this.getGameKeyEventList_0()
        l_size := l_list.size_0()
        l_index := 0
        jforN110811 := true
        while ((jforN110811 ? (jforN110811 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := l_list.get_1(l_index)
            l_key := GameKeyEventUtil.getKey_1(l_anyType)
            this.f_inputProcessorArray[l_key + 1].processEvent_2(l_layerManager, GameKeyEvent.f_NONE)
        }
        l_list.clear_0()
        this.groundFriction_0()
        this.move_0()
    }
    accelerate_1(l_accelerate) {
        this.getVehicleProperties_0().getVelocityProperties_0().addVelocityi_3(l_accelerate.getUnscaled_0(), this.f_rotationAnimationInterfaceP.getAngleInfoP_0().getAngle_0(), 90)
    }
    fireAll_1(l_layerManager) {
        l_angleInfo := this.f_rotationAnimationInterfaceP.getAngleInfoP_0()
        l_angle := JR.d2i(((l_angleInfo.getAngle_0() + this.f_slightAngle)))
        this.f_hashtable.put_2(SmallIntegerSingletonFactory.getInstance_0().getAt_1(1), SmallIntegerSingletonFactory.getInstance_0().getAt_1(JR.d2i(AngleFactory.getInstance_0().getAt_1(l_angle).getValue_0())))
        l_salvoInterface := this.getPartInterfaceArray_0()[1]
        l_salvoInterface.process_3(l_layerManager, JR.i16(l_angle), JR.i16(90))
    }
    downgrade_0() {
        if ((this.getLevel_0() > 1)) {
            super.downgrade_0()
        }
    }
    upgrade_0() {
        super.upgrade_0()
        this.initRangeHack_0()
    }
    groundFriction_0() {
        l_vehicleFrictionProperties := this.getVehicleProperties_0().getVehicleFrictionProperties_0()
        this.getVehicleProperties_0().getVehicleFrictionProperties_0().friction_2(this.getVehicleProperties_0().getVelocityProperties_0(), l_vehicleFrictionProperties.getTireFrictionNominator_0())
    }
    trackTo_1(l_reason) {
        l_waypointBehaviorBase := this.f_waypointBehaviorBase
        l_nextUnvisitedPathGeographicMapCellPosition := l_waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()
        l_point := l_nextUnvisitedPathGeographicMapCellPosition.getMidPoint_0()
        l_dx := JR.i32((JR.i32(this.getXP_0() + this.getHalfWidth_0())) - l_point.getX_0())
        l_dy := JR.i32((JR.i32(this.getYP_0() + this.getHalfHeight_0())) - l_point.getY_0())
        this.f_rtsLogHelper.trackTo_5(this, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason)
        this.trackToDXY_2(l_dx, l_dy)
    }
    trackToDXY_2(l_dx, l_dy) {
        l_angleOfTarget := 0
        this.trackToDXYTargetAngle_3(l_dx, l_dy, l_angleOfTarget)
    }
    turnTo_3(l_dx, l_dy, l_targetAngle) {
        l_waypointBehaviorBase := this.f_waypointBehaviorBase
        l_nextUnvisitedPathGeographicMapCellPosition := l_waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()
        l_evading := false
        if ((JR.eq(this.getUnitWaypointBehavior_0().getSensorAction_0(), SensorActionFactory.getInstance_0().f_EVADE))) {
            this.f_rtsLogHelper.evade_1(this)
            l_evading := true
            l_targetAngle := JR.i32(l_targetAngle + 180)
        }
        l_angleInfo := this.f_rotationAnimationInterfaceP.getAngleInfoP_0()
        l_angle := FrameUtil.getInstance_0().adjustAngleToFrameAngle_1(JR.i32(l_angleInfo.getAngle_0() - 270))
        this.f_rtsLogHelper.turnTo_8(this, l_dx, l_dy, l_angleInfo, l_angle, this.f_movementAngle, l_evading, l_targetAngle)
        l_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
        if (((l_dx == 0) && (l_dy == 0))) {
            this.f_rtsLogHelper.doneMoving_1(this)
            return true
        } else if (((JR.d2i(this.f_movementAngle.getValue_0())) == l_angle)) {
            if (((l_dx > 0) && (JR.eq(this.f_movementAngle, this.f_angleFactory.f_LEFT)))) {
                this.f_rtsLogHelper.movingLeft_1(this)
                return false
            }
            if (((l_dx < 0) && (JR.eq(this.f_movementAngle, this.f_angleFactory.f_RIGHT)))) {
                this.f_rtsLogHelper.movingRight_1(this)
                return false
            }
            if (((l_dy > 0) && (JR.eq(this.f_movementAngle, this.f_angleFactory.f_UP)))) {
                this.f_rtsLogHelper.movingUp_1(this)
                return false
            }
            if (((l_dy < 0) && (JR.eq(this.f_movementAngle, this.f_angleFactory.f_DOWN)))) {
                this.f_rtsLogHelper.movingDown_1(this)
                return false
            }
            this.f_rtsLogHelper.currentMoveEnded_1(this)
            if (((JR.eq(this.f_movementAngle, this.f_angleFactory.f_LEFT)) || (JR.eq(this.f_movementAngle, this.f_angleFactory.f_RIGHT)))) {
                this.handleDeltalY_2(l_dx, l_dy)
            } else if (((JR.eq(this.f_movementAngle, this.f_angleFactory.f_UP)) || (JR.eq(this.f_movementAngle, this.f_angleFactory.f_DOWN)))) {
                this.handleDeltalX_2(l_dx, l_dy)
            }
            return true
        } else {
            if ((!JR.eq(l_nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
                if ((!JR.eq(this.f_steeringInsideGeographicMapCellPosition, l_nextUnvisitedPathGeographicMapCellPosition))) {
                    if (((Math.abs_1(l_dx) > Math.abs_1(l_dy)) && (l_dy != 0))) {
                        this.handleDeltalY_2(l_dx, l_dy)
                    } else if ((l_dx != 0)) {
                        this.handleDeltalX_2(l_dx, l_dy)
                    } else {
                        this.handleDeltalY_2(l_dx, l_dy)
                    }
                }
                l_deltaAngle2 := (this.f_movementAngle.getValue_0() - l_angle)
                if ((l_deltaAngle2 > 0)) {
                    this.f_rtsLogHelper.rotateRight_1(this)
                    this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_RIGHT))
                } else {
                    this.f_rtsLogHelper.rotateLeft_1(this)
                    this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_LEFT))
                }
                return true
            } else {
                this.f_rtsLogHelper.noRotation_1(this)
            }
            return false
        }
    }
    handleDeltalX_2(l_dx, l_dy) {
        l_waypointBehaviorBase := this.f_waypointBehaviorBase
        l_nextUnvisitedPathGeographicMapCellPosition := l_waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()
        if ((l_dx > 0)) {
            this.f_movementAngle := this.f_angleFactory.f_LEFT
            this.f_steeringInsideGeographicMapCellPosition := l_nextUnvisitedPathGeographicMapCellPosition
        } else {
            this.f_movementAngle := this.f_angleFactory.f_RIGHT
            this.f_steeringInsideGeographicMapCellPosition := l_nextUnvisitedPathGeographicMapCellPosition
        }
        this.f_rtsLogHelper.handle_2(this, this.f_movementAngle)
    }
    handleDeltalY_2(l_dx, l_dy) {
        l_waypointBehaviorBase := this.f_waypointBehaviorBase
        l_nextUnvisitedPathGeographicMapCellPosition := l_waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()
        if ((l_dy > 0)) {
            this.f_movementAngle := this.f_angleFactory.f_UP
            this.f_steeringInsideGeographicMapCellPosition := l_nextUnvisitedPathGeographicMapCellPosition
        } else {
            this.f_movementAngle := this.f_angleFactory.f_DOWN
            this.f_steeringInsideGeographicMapCellPosition := l_nextUnvisitedPathGeographicMapCellPosition
        }
        this.f_rtsLogHelper.handle_2(this, this.f_movementAngle)
    }
    trackToDXYTargetAngle_3(l_dx, l_dy, l_targetAngle) {
        l_list := this.getUnitWaypointBehavior_0().getSteeringVisitorList_0()
        if ((l_list.size_0() > 0)) {
            l_index := JR.i32(l_list.size_0() - 1)
            jforN115787 := true
            while ((jforN115787 ? (jforN115787 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_steeringVisitor := l_list.get_1(l_index)
                l_anyType := l_steeringVisitor.visit_1(this)
                if ((l_anyType == JNull)) {
                    l_list.removeAt_1(l_index)
                }
            }
            this.fireOrMove_0()
        } else if ((!this.turnTo_3(l_dx, l_dy, l_targetAngle))) {
            this.fireOrMove_0()
        }
    }
    fireOrMove_0() {
        l_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
        if (this.getUnitWaypointBehavior_0().needToMove_0()) {
            this.f_rtsLayer2LogHelper.steeringUp_1(this)
            if ((this.f_showMoreCaptionStates && (!this.f_captionAnimationHelper.isShowing_0()))) {
                this.f_captionAnimationHelper.update_2(UnitLayer.f_MOVE, this.f_basicColorFactory.f_GREEN)
            }
            this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_UP))
        } else {
            this.f_captionAnimationHelper.update_2(CommonPhoneStrings.getInstance_0().f_FIRE, this.f_basicColorFactory.f_RED)
            this.f_rtsLayer2LogHelper.steeringFireOrStop_1(this)
            this.allStop_0()
            this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_KEY_NUM0))
            TrackingEventHandler.getInstance_0().fireEvent_1(this.getTrackingEvent_0())
        }
    }
    move_0() {
        try {
            l_velocityProperties := this.getVehicleProperties_0().getVelocityProperties_0()
            l_velocityXScaled := l_velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0()
            l_velocityYScaled := l_velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0()
            this.getUnitWaypointBehavior_0().move_0()
            if (((l_velocityXScaled != 0) || (l_velocityYScaled != 0))) {
                this.getUnitWaypointBehavior_0().setMoving_1(true)
                l_geographicMapCompositeInterface := this.f_allBinaryGameLayerManagerP
                l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
                this.f_layerPartialCellPositionsUtil.getAllDXY_5(l_geographicMapInterface, this, JR.i32(l_velocityXScaled), JR.i32(l_velocityYScaled), UnitLayer.getPartialpositionlist_0())
                l_cellPosition := DropCellPositionHistory.getInstance_0().getCellPositionWithDrop_1(UnitLayer.getPartialpositionlist_0())
                if ((JR.eq(l_cellPosition, this.f_cellPositionFactory.f_NONE))) {
                    l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
                    l_tiledLayerUtil := TiledLayerUtil.getInstance_0()
                    l_x := (this.f_x + JR.i32(l_velocityXScaled))
                    l_y := (this.f_y + JR.i32(l_velocityYScaled))
                    l_x := l_tiledLayerUtil.keepOnMapX_3(l_tiledLayer, l_x, this.getWidth_0())
                    l_y := l_tiledLayerUtil.keepOnMapY_3(l_tiledLayer, l_y, this.getHeight_0())
                    this.setPosition_3(l_x, l_y, this.f_z)
                } else {
                    l_allbinaryLayer := DropCellPositionHistory.getInstance_0().getLayerInterface_1(l_cellPosition)
                    this.getUnitWaypointBehavior_0().setMovingFromStopped_1(false)
                    this.getUnitWaypointBehavior_0().addBuildingChase_2(l_allbinaryLayer, l_cellPosition)
                }
            }
            if (this.getUnitWaypointBehavior_0().isMoving_0()) {
                TrackingEventHandler.getInstance_0().fireEvent_1(this.getTrackingEvent_0())
            } else {
                this.getUnitWaypointBehavior_0().setMovingFromStopped_1(false)
            }
            if ((this.getUnitWaypointBehavior_0().isMovingFromStopped_0() && this.isVisible_0())) {
                SecondaryPlayerQueueFactory.getInstance_0().add_1(this.f_moveSoundInterface)
            }
        } catch Any as jcaughtN116793e {
            jcaughtN116793 := JR.caught(jcaughtN116793e)
            if (JR.instanceOf(jcaughtN116793, "Exception")) {
                l_e := jcaughtN116793
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "move", l_e)
            } else {
                throw jcaughtN116793
            }
        }
    }
    allStop_0() {
        l_velocityProperties := this.getVehicleProperties_0().getVelocityProperties_0()
        l_velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
        l_velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0)
    }
    paint_1(l_graphics) {
        if (this.isVisible_0()) {
            super.paint_1(l_graphics)
            l_viewPosition := this.getViewPosition_0()
            l_viewX := l_viewPosition.getX_0()
            l_viewY := l_viewPosition.getY_0()
            this.f_decalAnimation.paintXY_3(l_graphics, l_viewX, l_viewY)
            this.f_rangeAnimation.paintXY_3(l_graphics, l_viewX, l_viewY)
            this.f_sensorRangeAnimation.paintXY_3(l_graphics, l_viewX, l_viewY)
            this.f_damageFloatersPaintableInterface.paint_1(l_graphics)
            this.f_healthBar.paint_1(l_graphics)
            this.f_captionAnimationHelper.paintXY_3(l_graphics, l_viewX, l_viewY)
            this.f_pathAnimation.paintXY_3(l_graphics, l_viewX, l_viewY)
            this.f_resourceAnimation.paintXY_3(l_graphics, l_viewX, l_viewY)
        }
    }
    onBuildingEvent_1(l_event) {
        l_buildingLayer := l_event.getRtsLayer_0()
        this.getUnitWaypointBehavior_0().moveAwayFromBuilding_1(l_buildingLayer)
    }
    getVehicleProperties_0() {
        return this.f_vehicleProperties
    }
    damage_2(l_damage, l_damageType) {
        super.damage_2(l_damage, l_damageType)
        this.f_damageFloaters.add_1(l_damage)
        if ((l_damage > 0)) {
            this.getHealthInterface_0().damage_1(l_damage)
        }
    }
    getDamage_1(l_damageType) {
        return 0
    }
    setDestroyed_1(l_destroyed) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "setDestroyed")
        super.setDestroyed_1(l_destroyed)
        if (this.isDestroyed_0()) {
            WaypointEventHandlerFactory.getInstance_1(this.getGroupInterface_0()[1]).removeListener_1(this.getUnitWaypointBehavior_0())
            TrackingEventHandler.getInstance_0().removeListener_1(this)
            BuildingEventHandler.getInstance_0().removeListener_1(this)
            if ((!this.getHealthInterface_0().isAlive_0())) {
                l_damage := this.getHealthInterface_0().getMaxHealth_0()
                if ((l_damage > 10)) {
                    SecondaryPlayerQueueFactory.getInstance_0().add_1(ExplosionBasicSound.getInstance_0())
                    if ((l_damage < 100)) {
                        this.f_shakeListener.onSmallShakeEvent_0()
                        this.f_vibration.vibrate_3(this.f_duration, 0, 0)
                    } else if ((l_damage < 1000)) {
                        this.f_shakeListener.onMediumShakeEvent_0()
                        this.f_vibration.vibrate_3((this.f_duration * 2), 0, 0)
                    } else if ((l_damage < 3000)) {
                        this.f_shakeListener.onLargeShakeEvent_0()
                        this.f_vibration.vibrate_3((this.f_duration * 4), 0, 0)
                    }
                }
            }
        }
    }
    getLoad_0() {
        return this.f_resourceLoad
    }
    clearResourceAnimation_0() {
        this.f_resourceAnimation := NullIndexedAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    }
    setLoad_1(l_resource) {
        if ((l_resource > 0)) {
            this.f_resourceAnimation := this.f_initResourceAnimation
        } else {
            this.clearResourceAnimation_0()
        }
        this.f_resourceLoad := l_resource
    }
    addLoad_1(l_resource) {
        this.f_resourceLoad := JR.i32(this.f_resourceLoad + l_resource)
    }
    handleCost_1(l_ownerLayer) {
        if ((this.getLoad_0() > 0)) {
            this.f_CAPITAL_EVENT.setValue_1(this.getLoad_0())
            CapitalEventHandlerFactory.getInstance_1(l_ownerLayer.getGroupInterface_0()[1]).fireEvent_1(this.f_CAPITAL_EVENT)
            this.setLoad_1(0)
        }
    }
    createHudPaintable_0() {
        l_rtsLayerHudPaintable := RTSLayerHudPaintable.getInstance_0()
        l_rtsLayerHudPaintable.setBasicColorP_1(this.f_allBinaryGameLayerManagerP.getForegroundBasicColor_0())
        l_rtsLayerHudPaintable.setRtsLayer_1(this)
        return l_rtsLayerHudPaintable
    }
    getHudPaintable_0() {
        l_rtsLayerHudPaintable := RTSLayerHudPaintable.getInstance_0()
        return l_rtsLayerHudPaintable
    }
    getType_0() {
        return 1
    }
    static getStaticType_0() {
        return 1
    }
    getUnitWaypointBehavior_0() {
        return this.getWaypointBehavior_0()
    }
    getTrackingEvent_0() {
        return this.f_trackingEvent
    }
    getCaptionAnimationHelper_0() {
        return this.f_captionAnimationHelper
    }
    isSelfUpgradeable_0() {
        return false
    }
    getMaxResourceLoad_0() {
        return this.f_maxResourceLoad
    }
    static getPartialpositionlist_0() {
        return UnitLayer.f_partialPositionList
    }
}


