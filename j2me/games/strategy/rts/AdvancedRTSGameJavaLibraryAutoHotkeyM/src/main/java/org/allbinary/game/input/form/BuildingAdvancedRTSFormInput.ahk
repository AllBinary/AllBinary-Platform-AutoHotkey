; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class BuildingAdvancedRTSFormInput extends BuildingRTSFormInput {
    f_atLeastOneHouseGameNotificationEvent := JNull
    f_BUILD_BUILDING_RTS_LAYER_EVENT := JNull

    initFields_BuildingAdvancedRTSFormInput() {
        this.f_BUILD_BUILDING_RTS_LAYER_EVENT := RTSLayerEvent().jinit_RTSLayerEvent_1(NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER)
    }
    jinit_BuildingAdvancedRTSFormInput_2(l_groupInterface, l_isUnitProducer) {
        this.jinit_BuildingRTSFormInput_2(l_groupInterface, l_isUnitProducer)
        this.initFields_BuildingAdvancedRTSFormInput()
        l_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_atLeastOneHouseGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, "Build At Least One House First", SmallIntegerSingletonFactory.getInstance_0().getAt_1(2), l_basicColorFactory.f_WHITE, BooleanFactory.getInstance_0().f_FALSE)
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        this.f_atLeastOneHouseGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
    }
    isPositionBlocked_0() {
        if ((DropCellPositionHistory.getInstance_0().isCellPositionWithDrop_1(this.getSelectedGeographicCellPosition_0()) || WaypointCellPositionHistory.getInstance_0().isCellPositionWithDrop_1(this.getSelectedGeographicCellPosition_0()))) {
            return true
        } else {
            return false
        }
    }
    isBuildAttemptValid_2(l_rtsPlayerLayerInterface, l_layerInterface) {
        l_advancedRTSPlayerLayerInterface := l_rtsPlayerLayerInterface
        l_advancedPlayerOwnedRTSLayers := l_advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0()
        l_totalHouses := l_advancedPlayerOwnedRTSLayers.getHouseList_0().size_0()
        if (((l_totalHouses < 1) && (l_layerInterface.getName_0().indexOf_1(" House") < 0))) {
            l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_atLeastOneHouseGameNotificationEvent)
            }
            return false
        }
        return super.isBuildAttemptValid_2(l_rtsPlayerLayerInterface, l_layerInterface)
    }
    add_3(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface) {
        this.f_BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer_1(l_layerInterface)
        BuildingEventHandler.getInstance_0().fireEvent_1(this.f_BUILD_BUILDING_RTS_LAYER_EVENT)
        if ((l_rtsPlayerLayerInterface).isLocalPlayer_0()) {
            LocalPlayerBuildingEventHandler.getInstance_0().fireEvent_1(this.f_BUILD_BUILDING_RTS_LAYER_EVENT)
        }
        super.add_3(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface)
    }
}


