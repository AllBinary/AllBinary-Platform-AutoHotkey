; Generated Code Do Not Modify
; package org.allbinary.game.layer.building

class BuildingLayer extends AdvancedRTSGameLayer {
    static jinterfaces := " RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface "
    f_buildingLevelCost := 0
    f_productivity := 0
    f_efficiency := 0
    f_efficiencyPerLevel := 0
    f_trackingEvent := JNull
    f_damageFloaters := JNull
    f_damageFloatersPaintableInterface := JNull
    f_healthBar := JNull
    f_pathsHashtable := JNull
    f_local := false
    f_timeDelayHelper := JNull

    initFields_BuildingLayer() {
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(3000)
    }
    static createSimulated_0() {
        l_nullAnimationInterfaceFactoryInterface := NullAnimationFactory.getFactoryInstance_0()
        l_nullIndexedAnimationInterfaceFactoryInterface := NullIndexedAnimationFactory.getFactoryInstance_0()
        return BuildingLayer().jinit_BuildingLayer_17(RemoteInfo.f_REMOTE_INFO, SimulatedBuildingPropertiesFactory.getInstance_0(), AdvancedRTSProperties.createPropertiesSimulated_0(), GroupFactory.getInstance_0().f_NULL_GROUP_ARRAY, StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING, Health.f_NULL_HEALTH, NullRTSFormInputFactory.getInstance_0(), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance_0(), RectangleFactory.f_SINGLETON, 0, 0)
    }
    jinit_BuildingLayer_17(l_remoteInfo, l_buildingPropertiesFactory, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y) {
        this.jinit_AdvancedRTSGameLayer_18(l_remoteInfo, NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition_0())
        this.initFields_BuildingLayer()
        this.setCollidableInferface_1(CollidableRTSBehavior().jinit_CollidableRTSBehavior_1(true))
        this.getWaypointBehavior_0().setWaypoint_1(Waypoint().jinit_Waypoint_2(this, SelectSound.getInstance_0()))
        this.f_damageFloaters := l_buildingPropertiesFactory.getDamageFloaters_1(this)
        this.f_damageFloatersPaintableInterface := l_buildingPropertiesFactory.f_damageFloatersPaintableInterface
        this.f_healthBar := l_buildingPropertiesFactory.getHealthBar_1(this)
        this.f_pathsHashtable := l_buildingPropertiesFactory.getHashtable_0()
        this.setMaxLevel_1(30)
        this.setProductivity_1(1)
        this.setEfficiency_1(this.calculateEfficiency_0())
        this.f_efficiencyPerLevel := l_buildingPropertiesFactory.getEfficiencyPerLevel_1(this)
        this.f_efficiency := this.f_efficiencyPerLevel
        this.generateMoveOutOfBuildAreaPaths_0()
        this.f_trackingEvent := l_buildingPropertiesFactory.getTrackingEvent_1(this)
        return this
    }
    initVisibility_1(l_rtsPlayerLayerInterface) {
        l_advancedRTSPlayerLayerInterface := l_rtsPlayerLayerInterface
        if (l_advancedRTSPlayerLayerInterface.isLocalPlayer_0()) {
            this.f_local := true
            this.addVisibility_0()
        } else {
            this.f_local := false
        }
        super.initVisibility_1(l_rtsPlayerLayerInterface)
    }
    construct_1(l_rtsPlayerLayerInterface) {
        super.construct_1(l_rtsPlayerLayerInterface)
        TrackingEventHandler.getInstance_0().addListenerInterface_1(this)
    }
    onMovement_1(l_trackingEvent) {
        try {
            l_layerInterface := l_trackingEvent.getLayerInterface_0()
            if ((!JR.eq(l_layerInterface.getGroupInterface_0()[1], this.getGroupInterface_0()[1]))) {
                l_layerInterface.onMovementFound_1(this.f_trackingEvent)
            }
        } catch Any as jcaughtN87517e {
            jcaughtN87517 := JR.caught(jcaughtN87517e)
            if (JR.instanceOf(jcaughtN87517, "Exception")) {
                l_e := jcaughtN87517
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onMovement", l_e)
            } else {
                throw jcaughtN87517
            }
        }
    }
    processBuiltTick_1(l_allBinaryLayerManager) {
        if (this.getHealthInterface_0().isDamaged_0()) {
            this.setAnimationInterface_1(this.f_destroyAnimationInterface)
        }
        if ((!this.getHealthInterface_0().isAlive_0())) {
            if (this.isReadyForExplosion_0()) {
                l_currentFrame := this.f_destroyAnimationInterface.getFrame_0()
                l_size := JR.i32(this.f_destroyAnimationInterface.getSize_0() - 1)
                if (((l_currentFrame == l_size) && (!this.f_timeDelayHelper.isTimeTNT_0()))) {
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
                this.f_timeDelayHelper.setStartTimeTNT_0()
                this.setReadyForExplosion_1(true)
            }
        } else {
            super.processBuiltTick_1(l_allBinaryLayerManager)
        }
        this.f_indexedButShouldBeRotationAnimationInterface.nextFrame_0()
    }
    calculateEfficiency_0() {
        return this.f_efficiencyPerLevel
    }
    getCost_0() {
        l_total := RTSLayerUtil.getInstance_0().getCostExponential_1((JR.i32(this.getLevel_0() * this.getBuildingLevelCost_0())))
        return JR.i32(l_total)
    }
    getDowngradeCost_0() {
        l_downgradeCost := RTSLayerUtil.getInstance_0().getCostExponential_1((JR.i32((JR.i32(this.getLevel_0() - 1)) * this.getBuildingLevelCost_0())))
        this.f_logUtil.putF_3(("Cost: " . JR.str(l_downgradeCost)), this, "getDowngradeCost")
        return JR.idiv(JR.i32(JR.i32(l_downgradeCost) * 9), 10)
    }
    getUpgradeCost_0() {
        l_upgradeCost := RTSLayerUtil.getInstance_0().getCostExponential_1((JR.i32((JR.i32(this.getLevel_0() + 1)) * this.getBuildingLevelCost_0())))
        return JR.i32(l_upgradeCost)
    }
    downgrade_0() {
        super.downgrade_0()
        this.setProductivity_1(JR.i32(this.getProductivity_0() - 1))
        this.setEfficiency_1(JR.i32(this.getEfficiency_0() - this.calculateEfficiency_0()))
        this.getHealthInterface_0().setMaxHealth_1(JR.i32(this.getHealthInterface_0().getMaxHealth_0() - (JR.i32((JR.i32(this.getLevel_0() + 1)) * 100))))
    }
    upgrade_0() {
        super.upgrade_0()
        this.setProductivity_1(JR.i32(this.getProductivity_0() + 1))
        this.setEfficiency_1(JR.i32(this.getEfficiency_0() + this.calculateEfficiency_0()))
        this.getHealthInterface_0().setMaxHealth_1(JR.i32(this.getHealthInterface_0().getMaxHealth_0() + (JR.i32(this.getLevel_0() * 100))))
    }
    getBuildingLevelCost_0() {
        return this.f_buildingLevelCost
    }
    setBuildingLevelCost_1(l_buildingLevelCost) {
        this.f_buildingLevelCost := l_buildingLevelCost
    }
    getProductivity_0() {
        return this.f_productivity
    }
    setProductivity_1(l_productivity) {
        this.f_productivity := l_productivity
    }
    getEfficiency_0() {
        return this.f_efficiency
    }
    setEfficiency_1(l_efficiency) {
        this.f_efficiency := l_efficiency
    }
    generateMoveOutOfBuildAreaPaths_0() {
        l_occupyList := this.f_geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
        l_surroundList := this.f_geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()
        l_NO_DIRECTION := DirectionFactory.getInstance_0().f_NO_DIRECTION
        l_geographicMapDirectionUtil := GeographicMapDirectionUtil.getInstance_0()
        l_pathsList := JNull
        l_occupyGeographicMapCellPosition := JNull
        l_surroundGeographicMapCellPosition := JNull
        l_list := JNull
        l_index2 := JR.i32(l_occupyList.size_0() - 1)
        jforN90337 := true
        while ((jforN90337 ? (jforN90337 := false, true) : (l_index2--, true)) && ((l_index2 >= 0))) {
            l_pathsList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_occupyGeographicMapCellPosition := l_occupyList.get_1(l_index2)
            l_index := JR.i32(l_surroundList.size_0() - 1)
            jforN90430 := true
            while ((jforN90430 ? (jforN90430 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_surroundGeographicMapCellPosition := l_surroundList.get_1(l_index)
                if ((!JR.eq(l_geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition_2(l_surroundGeographicMapCellPosition, l_occupyGeographicMapCellPosition), l_NO_DIRECTION))) {
                    l_list := BasicArrayListS().jinit_BasicArrayListS_1(1)
                    l_list.add_1(l_surroundGeographicMapCellPosition)
                    l_pathsList.add_1(l_list)
                }
            }
            this.f_pathsHashtable.put_2(l_occupyGeographicMapCellPosition, l_pathsList)
        }
    }
    getMoveOutOfBuildAreaPath_1(l_geographicMapCellPosition) {
        l_pathsList := this.f_pathsHashtable.get_1(l_geographicMapCellPosition)
        return l_pathsList
    }
    getEndGeographicMapCellPositionList_0() {
        return this.f_geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()
    }
    shouldHandleStartSameAsEnd_0() {
        return false
    }
    paint_1(l_graphics) {
        if (this.isVisible_0()) {
            super.paint_1(l_graphics)
            this.f_damageFloatersPaintableInterface.paint_1(l_graphics)
            this.f_healthBar.paint_1(l_graphics)
        }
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
    addVisibility_0() {
        l_geographicMapCellPositionArea := this.f_geographicMapCellPositionAreaBase
        l_occupyList := l_geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        VisibleCellPositionsSingleton.getInstance_0().addStationaryCellPositions_1(l_occupyList)
        l_surroundList := l_geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0()
        VisibleCellPositionsSingleton.getInstance_0().addStationaryCellPositions_1(l_surroundList)
    }
    removeVisibility_0() {
        l_occupyList := this.f_geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
        VisibleCellPositionsSingleton.getInstance_0().removeStationaryCellPositions_1(l_occupyList)
        l_surroundList := this.f_geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()
        VisibleCellPositionsSingleton.getInstance_0().removeStationaryCellPositions_1(l_surroundList)
    }
    setDestroyed_1(l_destroyed) {
        super.setDestroyed_1(l_destroyed)
        if (this.isDestroyed_0()) {
            DropCellPositionHistory.getInstance_0().removeAll_1(this)
            TrackingEventHandler.getInstance_0().removeListener_1(this)
            if (this.f_local) {
                this.removeVisibility_0()
            }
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
    createHudPaintable_0() {
        l_buildingInfoHudPaintable := BuildingInfoHudPaintable.getInstance_0()
        l_buildingInfoHudPaintable.setBasicColorP_1(this.f_allBinaryGameLayerManagerP.getForegroundBasicColor_0())
        l_buildingInfoHudPaintable.setRtsLayer_1(this)
        return l_buildingInfoHudPaintable
    }
    getHudPaintable_0() {
        l_buildingInfoHudPaintable := BuildingInfoHudPaintable.getInstance_0()
        return l_buildingInfoHudPaintable
    }
    getType_0() {
        return BuildingLayer.getStaticType_0()
    }
    static getStaticType_0() {
        return 2
    }
    getRotationAnimationInterface_0() {
        return super.getRotationAnimationInterface_0()
    }
    setFrame_1(l_index) {
        super.setFrame_1(l_index)
    }
}


