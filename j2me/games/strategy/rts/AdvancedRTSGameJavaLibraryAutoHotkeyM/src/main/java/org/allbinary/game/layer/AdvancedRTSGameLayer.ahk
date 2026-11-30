; Generated Code Do Not Modify
; package org.allbinary.game.layer

class AdvancedRTSGameLayer extends RTSLayer {
    static jinterfaces := " DestroyedEventListenerInterface "
    f_shakeListener := JNull
    f_vibration := JNull
    f_duration := 0
    f_parentLayer := JNull
    f_waypointBehaviorBase := JNull

    initFields_AdvancedRTSGameLayer() {
        this.f_parentLayer := NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER
        this.f_waypointBehaviorBase := NullTickable.getInstance_0()
    }
    static createSimulated_0() {
        l_nullAnimationInterfaceFactoryInterface := NullAnimationFactory.getFactoryInstance_0()
        l_nullIndexedAnimationInterfaceFactoryInterface := NullIndexedAnimationFactory.getFactoryInstance_0()
        return AdvancedRTSGameLayer().jinit_AdvancedRTSGameLayer_18(RemoteInfo.f_REMOTE_INFO, NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER, AdvancedRTSProperties.createPropertiesSimulated_0(), GroupFactory.getInstance_0().f_NULL_GROUP_ARRAY, StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING, Health.f_NULL_HEALTH, NullRTSFormInputFactory.getInstance_0(), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance_0(), RectangleFactory.f_SINGLETON, 0, 0, TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition_0())
    }
    jinit_AdvancedRTSGameLayer_18(l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition) {
        this.jinit_RTSLayer_16(l_remoteInfo, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition)
        this.initFields_AdvancedRTSGameLayer()
        this.setVisible_1(false)
        this.setWaypointBehavior_1(WaypointBehaviorBase().jinit_WaypointBehaviorBase_0())
        this.f_shakeListener := l_advancedRTSProperties.f_shakeListener
        this.f_vibration := l_advancedRTSProperties.f_vibration
        this.f_duration := l_advancedRTSProperties.f_duration
        this.setParentLayer_1(l_parentLayer)
        return this
    }
    updateWaypointBehavior_1(l_geographicMapInterface) {
        super.updateWaypointBehavior_1(l_geographicMapInterface)
        this.getWaypointBehavior_0().getWaypoint_0().setAllBinaryGameLayerManager_1(this.f_allBinaryGameLayerManagerP)
    }
    initVisibility_1(l_rtsPlayerLayerInterface) {
        l_advancedRTSPlayerLayerInterface := l_rtsPlayerLayerInterface
        if ((l_advancedRTSPlayerLayerInterface.isLocalPlayer_0() || (JR.eq(l_advancedRTSPlayerLayerInterface.getGameType_0(), GameTypeFactory.getInstance_0().f_BOT)))) {
            this.setVisible_1(true)
        } else {
            this.setVisible_1(false)
        }
    }
    construct_1(l_rtsPlayerLayerInterface) {
        super.construct_1(l_rtsPlayerLayerInterface)
        this.initVisibility_1(l_rtsPlayerLayerInterface)
        BuildingEventHandler.getInstance_0().addListenerInterface_1(this.getWaypointBehavior_0().getWaypoint_0())
    }
    setDestroyed_1(l_destroyed) {
        super.setDestroyed_1(l_destroyed)
        if (this.isDestroyed_0()) {
            BuildingEventHandler.getInstance_0().removeListener_1(this.getWaypointBehavior_0().getWaypoint_0())
            BuildingEventHandler.getInstance_0().removeListener_1(this)
            DestroyedEventHandler.getInstance_0().addListener_1(this)
            RTSLayerUtil.getInstance_0().destroyAndClear_1(this.getWaypointBehavior_0().getOwnedWaypointList_0())
        }
    }
    getParentLayer_0() {
        return this.f_parentLayer
    }
    setParentLayer_1(l_parentLayer) {
        this.f_parentLayer := l_parentLayer
    }
    getWaypointBehavior_0() {
        return this.f_waypointBehaviorBase
    }
    setWaypointBehavior_1(l_unitWaypointHelper) {
        this.f_waypointBehaviorBase := l_unitWaypointHelper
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
        if ((!JR.eq(this.f_parentLayer, NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER))) {
            l_parentAdvancedRTSGameLayer := this.f_parentLayer
            if ((!JR.eq(l_parentAdvancedRTSGameLayer.getType_0(), 1))) {
                return true
            }
        }
        return false
    }
    isWaypointListEmptyOrOnlyTargets_0() {
        if ((this.getType_0() != 1)) {
            return true
        }
        return false
    }
    buildingChase_2(l_allbinaryLayer, l_cellPosition) {
        l_geographicMapCellPosition := this.getCurrentGeographicMapCellPosition_0()
        l_buildingDirection := GeographicMapDirectionUtil.getInstance_0().getDirectionFromCellPositionToAdjacentCellPosition_2(l_geographicMapCellPosition, l_cellPosition)
        l_angleInfo := this.getRotationAnimationInterface_0().getAngleInfoP_0()
        l_angle := FrameUtil.getInstance_0().adjustAngleToFrameAngle_1(JR.i32(l_angleInfo.getAngle_0() + 90))
        l_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
        if ((JR.eq(l_buildingDirection, DirectionFactory.getInstance_0().f_UP))) {
            this.f_rtsLayer2LogHelper.buildingAbove_1(this)
            if (((l_angle > 180) && (l_angle < 360))) {
                this.f_rtsLayer2LogHelper.buildingChaseLeft_2(this, l_angle)
                this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_LEFT))
                if ((l_angle <= 190)) {
                    return true
                }
            } else {
                this.f_rtsLayer2LogHelper.buildingChaseRight_2(this, l_angle)
                this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_RIGHT))
                if ((l_angle >= 170)) {
                    return true
                }
            }
        } else if ((JR.eq(l_buildingDirection, DirectionFactory.getInstance_0().f_DOWN))) {
            this.f_rtsLayer2LogHelper.buildingDown_1(this)
            if (((l_angle > 180) && (l_angle < 360))) {
                this.f_rtsLayer2LogHelper.buildingChaseLeft_2(this, l_angle)
                this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_RIGHT))
                if ((l_angle > 315)) {
                    return true
                }
            } else {
                this.f_rtsLayer2LogHelper.buildingChaseRight_2(this, l_angle)
                this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_LEFT))
                if ((l_angle < 45)) {
                    return true
                }
            }
        } else if ((JR.eq(l_buildingDirection, DirectionFactory.getInstance_0().f_LEFT))) {
            this.f_rtsLayer2LogHelper.buildingLeft_0()
            if (((l_angle > 90) && (l_angle < 270))) {
                this.f_rtsLayer2LogHelper.buildingChaseDown_2(this, l_angle)
                this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_LEFT))
                if ((l_angle < 135)) {
                    return true
                }
            } else {
                this.f_rtsLayer2LogHelper.buildingChaseUp_2(this, l_angle)
                this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_RIGHT))
                if ((l_angle > 45)) {
                    return true
                }
            }
        } else if ((JR.eq(l_buildingDirection, DirectionFactory.getInstance_0().f_RIGHT))) {
            this.f_rtsLayer2LogHelper.buildingRight_0()
            if (((l_angle > 90) && (l_angle < 270))) {
                this.f_rtsLayer2LogHelper.buildingChaseDown_2(this, l_angle)
                this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_RIGHT))
                if ((l_angle > 225)) {
                    return true
                }
            } else {
                this.f_rtsLayer2LogHelper.buildingChaseUp_2(this, l_angle)
                this.getGameKeyEventList_0().add_1(l_gameKeyEventFactory.getInstanceForKey_2(this, Canvas.f_LEFT))
                if (((l_angle < 315) && (l_angle > 180))) {
                    return true
                }
            }
        } else {
            return true
        }
        return false
    }
    getSurroundingGeographicMapCellPositionList_0() {
        l_geographicMapCompositeInterface := this.f_allBinaryGameLayerManagerP
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        this.f_geographicMapCellPositionAreaBase.update_1(l_geographicMapInterface)
        return this.f_geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()
    }
    setSelected_1(l_selected) {
        super.setSelected_1(l_selected)
        if (this.f_debug) {
            if (l_selected) {
                this.f_waypointLogHelperP := WaypointSelectedLogHelper.getInstance_0()
                this.f_waypoint2LogHelperP := Waypoint2SelectedLogHelper.getInstance_0()
                this.f_waypointRunnableLogHelperP := WaypointRunnableSelectedLogHelper.getInstance_0()
            } else {
                this.f_waypointLogHelperP := WaypointLogHelper.getInstance_0()
                this.f_waypoint2LogHelperP := Waypoint2LogHelper.getInstance_0()
                this.f_waypointRunnableLogHelperP := WaypointRunnableLogHelper.getInstance_0()
            }
        }
    }
    onDestroyed_1(l_destroyedEvent) {
        try {
            l_layerInterface := l_destroyedEvent.getLayerInterface_0()
            if ((JR.eq(l_layerInterface, this))) {
                DestroyedEventHandler.getInstance_0().removeListener_1(this)
                l_waypoint := this.getWaypointBehavior_0().getWaypoint_0()
                l_waypoint.reset_0()
            }
        } catch Any as jcaughtN97750e {
            jcaughtN97750 := JR.caught(jcaughtN97750e)
            if (JR.instanceOf(jcaughtN97750, "Exception")) {
                l_e := jcaughtN97750
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onDestroyed", l_e)
            } else {
                throw jcaughtN97750
            }
        }
    }
}


