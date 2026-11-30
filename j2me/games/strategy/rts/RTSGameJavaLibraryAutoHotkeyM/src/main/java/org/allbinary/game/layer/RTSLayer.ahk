; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSLayer extends MultiPlayerGameLayer {
    static jinterfaces := " TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface "
    f_debug := false
    f_showMoreCaptionStates := false
    f_inputProcessorArray := JNull
    f_rtsLayer2LogHelper := JNull
    f_waypointLogHelperP := JNull
    f_waypoint2LogHelperP := JNull
    f_waypointRunnableLogHelperP := JNull
    f_rtsFormInput := JNull
    f_verticleBuildAnimationInterface := JNull
    f_rangeAnimation := JNull
    f_initRangeAnimation := JNull
    f_sensorRangeAnimation := JNull
    f_initSensorRangeAnimation := JNull
    f_baseAnimationInterface := JNull
    f_buildFrameTimeHelper := JNull
    f_buildAnimationInterface := JNull
    f_animationInterface := JNull
    f_initAnimationInterface := JNull
    f_indexedButShouldBeRotationAnimationInterface := JNull
    f_emptyAnimationInterface := JNull
    f_destroyAnimationInterface := JNull
    f_fireTimeHelper := JNull
    f_rootName := JNull
    f_hashtable := JNull
    f_BUILD_VALUE := 0
    f_geographicMapCellPositionAreaBase := JNull
    f_healthInterface := JNull
    f_level := 0
    f_maxLevel := 0
    f_hackVerticleBuild := 0
    f_slightAngle := 0
    f_percentCompleteP := 0
    f_destroyed := false
    f_selected := false
    f_rtsLayerUtil := JNull
    f_layerDistanceUtil := JNull
    static f_id := 0
    static f_MAIN_INDEX := 0
    static f_SECONDARY_INDEX := 1

    initFields_RTSLayer() {
        this.f_debug := true
        this.f_showMoreCaptionStates := this.f_debug
        this.f_inputProcessorArray := JR.newArray(InputFactory.getInstance_0().f_MAX, JNull)
        this.f_rtsLayer2LogHelper := RTSLayer2LogHelper.getInstance_0()
        this.f_waypointLogHelperP := WaypointLogHelper.getInstance_0()
        this.f_waypoint2LogHelperP := Waypoint2LogHelper.getInstance_0()
        this.f_waypointRunnableLogHelperP := WaypointRunnableLogHelper.getInstance_0()
        this.f_buildFrameTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(50)
        this.f_fireTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(700)
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
        this.f_BUILD_VALUE := 63
        this.f_healthInterface := Health.f_NULL_HEALTH
        this.f_level := 1
        this.f_maxLevel := 1
        this.f_hackVerticleBuild := this.f_BUILD_VALUE
        this.f_slightAngle := 0
        this.f_destroyed := false
        this.f_selected := false
        this.f_rtsLayerUtil := RTSLayerUtil.getInstance_0()
        this.f_layerDistanceUtil := LayerDistanceUtil.getInstance_0()
    }
    static createSimulatedInstance_1(l_remoteInfo) {
        l_nullAnimationInterfaceFactoryInterface := NullAnimationFactory.getFactoryInstance_0()
        l_nullIndexedAnimationInterfaceFactoryInterface := NullIndexedAnimationFactory.getFactoryInstance_0()
        return RTSLayer().jinit_RTSLayer_16(RemoteInfo.f_REMOTE_INFO, GroupFactory.getInstance_0().f_NULL_GROUP_ARRAY, StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING, Health.f_NULL_HEALTH, NullRTSFormInputFactory.getInstance_0(), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance_0(), RectangleFactory.f_SINGLETON, 0, 0, TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition_0())
    }
    jinit_RTSLayer_16(l_remoteInfo, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition) {
        this.jinit_MultiPlayerGameLayer_5(l_remoteInfo, l_groupInterface, l_name, l_rectangle, l_viewPosition)
        this.initFields_RTSLayer()
        this.initInputProcessors_0()
        this.f_rootName := l_rootName
        this.f_healthInterface := l_healthInterface
        this.f_rtsFormInput := l_rtsFormInput
        this.setPosition_3(l_x, l_y, this.f_z)
        this.f_verticleBuildAnimationInterface := l_verticleBuildAnimationInterfaceFactoryInterface.getInstance_1(0)
        this.f_buildAnimationInterface := l_buildAnimationInterfaceFactoryInterface.getInstance_1(0)
        this.f_baseAnimationInterface := l_baseAnimationInterfaceFactoryInterface.getInstance_1(0)
        this.f_emptyAnimationInterface := l_emptyAnimationInterfaceFactoryInterface.getInstance_1(0)
        this.f_indexedButShouldBeRotationAnimationInterface := l_animationInterfaceFactoryInterface.getInstance_1(0)
        this.f_initAnimationInterface := this.f_indexedButShouldBeRotationAnimationInterface
        this.f_destroyAnimationInterface := l_proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation_1(this.f_indexedButShouldBeRotationAnimationInterface)
        l_animation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        this.f_rangeAnimation := l_animation
        this.f_initRangeAnimation := l_animation
        this.f_sensorRangeAnimation := l_animation
        this.f_initSensorRangeAnimation := l_animation
        this.f_animationInterface := this.f_initAnimationInterface
        this.f_geographicMapCellPositionAreaBase := GeographicMapCellPositionArea().jinit_GeographicMapCellPositionArea_1(this)
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        l_geographicMapCompositeInterface := this.f_allBinaryGameLayerManagerP
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_viewPosition2 := this.getViewPosition_0()
        l_viewPosition2.setTiledLayer_1(l_tiledLayer)
        this.updateWaypointBehavior_1(l_geographicMapInterface)
    }
    updateWaypointBehavior_1(l_geographicMapInterface) {
        this.f_geographicMapCellPositionAreaBase.update_1(l_geographicMapInterface)
    }
    construct_1(l_rtsPlayerLayerInterface) {
        ViewPositionEventHandler.getInstance_0().addListener_1(this)
        this.f_animationInterface := this.f_buildAnimationInterface
        this.f_hackVerticleBuild := 0
    }
    select_0() {
        this.f_rangeAnimation := this.f_initRangeAnimation
        this.f_sensorRangeAnimation := this.f_initSensorRangeAnimation
        this.setSelected_1(true)
    }
    deselect_0() {
        l_animation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        this.f_rangeAnimation := l_animation
        this.f_sensorRangeAnimation := l_animation
        this.setSelected_1(false)
    }
    setSelected_1(l_selected) {
        this.f_selected := l_selected
    }
    isSelected_0() {
        return this.f_selected
    }
    getPercentComplete_0() {
        return this.f_percentCompleteP
    }
    getScrollSelectionForm_0() {
        return ScrollSelectionForm.getNullScrollSelectionForm_0()
    }
    initInputProcessors_0() {
        GameInputProcessorUtil.init_1(this.f_inputProcessorArray)
    }
    processBuiltTick_1(l_allBinaryLayerManager) {
        this.f_animationInterface := this.f_indexedButShouldBeRotationAnimationInterface
    }
    processTick_1(l_allBinaryLayerManager) {
        try {
            if (this.isCompleted_0()) {
                this.processBuiltTick_1(l_allBinaryLayerManager)
            } else {
                this.build_0()
            }
        } catch Any as jcaughtN89352e {
            jcaughtN89352 := JR.caught(jcaughtN89352e)
            if (JR.instanceOf(jcaughtN89352, "Exception")) {
                l_e := jcaughtN89352
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "processTick", l_e)
            } else {
                throw jcaughtN89352
            }
        }
    }
    processInput_1(l_layerManager) {
    }
    reload_0() {
    }
    onMovement_1(l_trackingEvent) {
    }
    onMovementFound_1(l_trackingEvent) {
    }
    paint_1(l_graphics) {
        super.paintFirst_1(l_graphics)
        l_viewPosition := this.getViewPosition_0()
        l_viewX := l_viewPosition.getX_0()
        l_viewY := l_viewPosition.getY_0()
        this.getAnimationInterface_0().paintXY_3(l_graphics, l_viewX, l_viewY)
    }
    damage_2(l_damage, l_damageType) {
    }
    getSourceId_0() {
        return RTSLayer.f_id
    }
    downgrade_0() {
        this.f_rtsLayerUtil.downgrade_1(this)
    }
    upgrade_0() {
        this.f_rtsLayerUtil.upgrade_1(this)
    }
    isCompleted_0() {
        if ((this.f_hackVerticleBuild < this.f_BUILD_VALUE)) {
            return false
        } else {
            return true
        }
    }
    build_0() {
        if (this.f_buildFrameTimeHelper.isTimeTNT_0()) {
            this.f_animationInterface := this.f_buildAnimationInterface
            this.f_verticleBuildAnimationInterface.nextFrame_0()
            this.f_hackVerticleBuild++
        }
        this.f_percentCompleteP := JR.idiv(JR.i32(100 * this.f_hackVerticleBuild), this.f_BUILD_VALUE)
        this.getHudPaintable_0().updateInfo_0()
    }
    isSelfUpgradeable_0() {
        return true
    }
    getCost_0() {
        return this.f_rtsLayerUtil.getCost_1(this)
    }
    getDowngradeCost_0() {
        return this.f_rtsLayerUtil.getDowngradeCost_1(this)
    }
    getUpgradeCost_0() {
        return this.f_rtsLayerUtil.getUpgradeCost_1(this)
    }
    isUpgradeable_0() {
        if ((this.getLevel_0() < this.getMaxLevel_0())) {
            return true
        } else {
            return false
        }
    }
    isDowngradeable_0() {
        if ((this.getLevel_0() > 1)) {
            return true
        } else {
            return false
        }
    }
    getLevel_0() {
        return this.f_level
    }
    setLevel_1(l_level) {
        this.f_level := l_level
    }
    getVerticleBuildAnimationInterface_0() {
        return this.f_verticleBuildAnimationInterface
    }
    getAnimationInterface_0() {
        return this.f_animationInterface
    }
    setAnimationInterface_1(l_animationInterface) {
        this.f_animationInterface := l_animationInterface
    }
    setTarget_1(l_targetGameLayer) {
        l_anotherTargetDistance := this.f_layerDistanceUtil.getDistance_2(this, l_targetGameLayer)
        l_waypointBehaviorBase := this.getWaypointBehavior_0()
        l_waypointBehaviorBase.setTargetWithDistance_2(l_targetGameLayer, l_anotherTargetDistance)
    }
    createHudPaintable_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getHudPaintable_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getMaxLevel_0() {
        return this.f_maxLevel
    }
    setMaxLevel_1(l_maxLevel) {
        this.f_maxLevel := l_maxLevel
    }
    getHealthInterface_0() {
        return this.f_healthInterface
    }
    setHealthInterface_1(l_healthInterface) {
        this.f_healthInterface := l_healthInterface
    }
    getRTSFormInput_0() {
        return this.f_rtsFormInput
    }
    isDestroyed_0() {
        return this.f_destroyed
    }
    setDestroyed_1(l_destroyed) {
        this.f_destroyed := l_destroyed
        if (this.isDestroyed_0()) {
            DestroyedLayerProcessor.getInstance_0().add_1(this)
            ViewPositionEventHandler.getInstance_0().removeListener_1(this)
        }
    }
    getEndGeographicMapCellPositionList_0() {
        return this.f_geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
    }
    getGeographicMapCellPositionArea_0() {
        return this.f_geographicMapCellPositionAreaBase
    }
    shouldHandleStartSameAsEnd_0() {
        return true
    }
    handleCost_1(l_ownerLayer) {
    }
    getWaypointBehavior_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getParentLayer_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getRTSLayer2LogHelper_0() {
        return this.f_rtsLayer2LogHelper
    }
    getWaypointLogHelper_0() {
        return this.f_waypointLogHelperP
    }
    getWaypoint2LogHelper_0() {
        return this.f_waypoint2LogHelperP
    }
    getWaypointRunnableLogHelper_0() {
        return this.f_waypointRunnableLogHelperP
    }
    shouldAddWaypointFromBuilding_0() {
        return false
    }
    getCaptionAnimationHelper_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    isShowMoreCaptionStates_0() {
        return this.f_showMoreCaptionStates
    }
    init_2(l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList) {
    }
    getCurrentGeographicMapCellPosition_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getTopLeftGeographicMapCellPosition_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getMoveOutOfBuildAreaPath_1(l_geographicMapCellPosition) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setClosestGeographicMapCellHistory_1(l_pathsList) {
    }
    teleportTo_1(l_geographicMapCellPosition) {
    }
    setLoad_1(l_resource) {
    }
    getSurroundingGeographicMapCellPositionList_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    trackTo_1(l_reason) {
    }
    trackToDXY_2(l_dx, l_dy) {
    }
    isWaypointListEmptyOrOnlyTargets_0() {
        return false
    }
    getTrackingEvent_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    buildingChase_2(l_allbinaryLayer, l_cellPosition) {
        return false
    }
    allStop_0() {
    }
    static getMinStaticType_0() {
        return 1
    }
    static getMaxStaticType_0() {
        return 4
    }
    static isRTSLayer_1(l_layerInterface) {
        if (((l_layerInterface.getType_0() >= RTSLayer.getMinStaticType_0()) && (l_layerInterface.getType_0() <= RTSLayer.getMaxStaticType_0()))) {
            return true
        }
        return false
    }
    implmentsTickableInterface_0() {
        return true
    }
    implmentsGameInputInterface_0() {
        return true
    }
    getRootName_0() {
        return this.f_rootName
    }
    getRotationAnimationInterface_0() {
        return this.f_indexedButShouldBeRotationAnimationInterface
    }
    setFrame_1(l_index) {
        this.getRotationAnimationInterface_0().setFrame_1(l_index)
    }
    setRotationAnimationInterface_1(l_rotationAnimationInterface) {
        this.f_indexedButShouldBeRotationAnimationInterface := l_rotationAnimationInterface
    }
}


