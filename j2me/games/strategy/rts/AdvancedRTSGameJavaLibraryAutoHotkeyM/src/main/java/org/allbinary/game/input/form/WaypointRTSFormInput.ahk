; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class WaypointRTSFormInput extends RTSFormInput {
    f_WAYPOINT_EVENT := JNull
    f_dragToSpotGameNotificationEvent := JNull
    f_spotTakenGameNotificationEvent := JNull
    f_buildingCollisionGameNotificationEvent := JNull
    f_roadCollisionGameNotificationEvent := JNull
    f_newWaypointGameNotificationEvent := JNull
    f_noMoneyGameNotificationEvent := JNull
    f_isPrimaryWaypointCreator := false
    f_stickyAssociatedRtsLayer := JNull

    initFields_WaypointRTSFormInput() {
        this.f_WAYPOINT_EVENT := RTSLayerEvent().jinit_RTSLayerEvent_1(NullRTSLayer.f_NULL_RTS_LAYER)
        this.f_stickyAssociatedRtsLayer := NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER
    }
    jinit_WaypointRTSFormInput_2(l_groupInterface, l_isPrimaryWaypointCreator) {
        this.jinit_RTSFormInput_1(l_groupInterface)
        this.initFields_WaypointRTSFormInput()
        this.f_isPrimaryWaypointCreator := l_isPrimaryWaypointCreator
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_dragToSpotGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_DRAG_TO_SPOT, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_WHITE, BooleanFactory.getInstance_0().f_FALSE)
        this.f_spotTakenGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_SPOT_TAKEN, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_WHITE, BooleanFactory.getInstance_0().f_FALSE)
        this.f_buildingCollisionGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_BUILDING_COLLISION, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_WHITE, BooleanFactory.getInstance_0().f_FALSE)
        this.f_roadCollisionGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_ROAD_COLLISION, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_WHITE, BooleanFactory.getInstance_0().f_FALSE)
        this.f_newWaypointGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_NEW_WAYPOINT, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_WHITE, BooleanFactory.getInstance_0().f_FALSE)
        this.f_noMoneyGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_NO_MONEY, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_WHITE, BooleanFactory.getInstance_0().f_FALSE)
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        this.f_dragToSpotGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_spotTakenGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_buildingCollisionGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_roadCollisionGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_newWaypointGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_noMoneyGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
    }
    processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point) {
        super.process_1(l_layerManager)
        if ((this.isStickyItemSelected_0() || (JR.eq(l_associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance_0())))) {
            if ((this.isStickyItemSelected_0() && (JR.eq(l_associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance_0())))) {
                l_geographicMapCompositeInterface := l_layerManager
                l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
                l_allBinaryTiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
                l_x := JR.i32(l_point.getX_0() + l_allBinaryTiledLayer.getXP_0())
                l_y := JR.i32(l_point.getY_0() + l_allBinaryTiledLayer.getYP_0())
                l_geographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXY_2(l_x, l_y)
                this.processCellPosition_3(l_rtsPlayerLayerInterface, l_layerManager, l_geographicMapCellPosition)
            } else {
                if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_dragToSpotGameNotificationEvent)
                }
            }
        } else {
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_spotTakenGameNotificationEvent)
            }
        }
    }
    processCellPosition_3(l_rtsPlayerLayerInterface, l_layerManager, l_geographicMapCellPosition) {
        l_itemIndex := this.getSelectedStickyItemIndex_0()
        if ((JR.eq(this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1], CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1] := this.getInstance_3(l_layerManager, this.getSelectedStickyItem_0(), l_geographicMapCellPosition)
        } else {
            l_cellPoint := l_geographicMapCellPosition.getPoint_0()
            l_rtsLayer := this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1]
            l_rtsLayer.setPosition_3(l_cellPoint.getX_0(), l_cellPoint.getY_0(), l_rtsLayer.getZP_0())
            l_geographicMapCompositeInterface := l_rtsLayer.f_allBinaryGameLayerManagerP
            l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
            l_rtsLayer.f_geographicMapCellPositionAreaBase.update_1(l_geographicMapInterface)
        }
        this.attemptBuild_4(l_rtsPlayerLayerInterface, l_layerManager, this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1], l_itemIndex)
    }
    processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index) {
        this.f_logUtil.putF_3(("Set Sticking Item: " . JR.str(l_item)), this, "processSticky")
        this.setSelectedStickyItem_1(l_item)
        this.setSelectedStickyItemIndex_1(l_index)
        this.setStickyItemSelected_1(true)
        this.f_stickyAssociatedRtsLayer := l_associatedRtsLayer
        this.getHashtable_0().put_2(Layer.f_ID, l_associatedRtsLayer)
    }
    attemptBuild_4(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex) {
        this.f_logUtil.putF_3(("Layer: " . JR.str(l_layerInterface)), this, "attemptBuild")
        if ((l_layerInterface == JNull)) {
            this.f_logUtil.put_4("Layer was null", this, "attemptBuild", Exception().jinit_Exception_0())
            return false
        }
        l_geographicMapCellPositionArea := l_layerInterface.f_geographicMapCellPositionAreaBase
        l_list := l_geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        if ((DropCellPositionHistory.getInstance_0().anyCellPositionWithDrop_1(l_list) || WaypointCellPositionHistory.getInstance_0().anyCellPositionWithDrop_1(l_list))) {
            l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_buildingCollisionGameNotificationEvent)
            }
            return false
        }
        l_geographicMapCompositeInterface := l_layerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        l_raceTrackGeographicMapCellTypeFactory := l_geographicMapInterface.getGeographicMapCellTypeFactory_0()
        l_geographicMapCellType := JNull
        l_index := l_list.size_0()
        while ((((--l_index) >= 0))) {
            l_geographicMapCellType := l_geographicMapInterface.getCellTypeAt_1(l_list.get_1(l_index))
            if (l_raceTrackGeographicMapCellTypeFactory.isPath_1(l_geographicMapCellType)) {
                l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
                if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_roadCollisionGameNotificationEvent)
                }
                return false
            }
        }
        l_cost := l_layerInterface.getCost_0()
        l_capital := l_rtsPlayerLayerInterface.getCapital_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Trying to Build: ")
        l_stringBuffer.append_1(l_layerInterface.getName_0())
        l_stringBuffer.append_1(" for: $")
        l_stringBuffer.appendint_1(l_cost)
        l_stringBuffer.append_1(" with ")
        l_stringBuffer.appendint_1(l_capital.getTotalMoney_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "attemptBuild")
        if ((l_cost <= l_capital.getTotalMoney_0())) {
            l_layerInterface.construct_1(l_rtsPlayerLayerInterface)
            this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1] := CollidableDestroyableDamageableLayer.getNullInstance_0()
            l_capital.removeMoney_1(l_cost)
            WaypointCellPositionHistory.getInstance_0().addList_2(l_list, l_layerInterface)
            l_geographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXY_2(l_layerInterface.getXP_0(), l_layerInterface.getYP_0())
            l_waypointLayer := l_layerInterface
            this.addWayPoint_1(l_waypointLayer)
            l_rtsPlayerGameInput := l_rtsPlayerLayerInterface.getPlayerGameInput_0()
            l_rtsPlayerGameInput.setSelectedRTSLayer_2(l_layerInterface, l_geographicMapCellPosition)
            l_advancedRTSPlayerLayerInterface := l_rtsPlayerLayerInterface
            l_advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0().addWaypoint_1(l_layerInterface)
            l_layerManager.append_1(l_layerInterface)
            l_waypointAvancedRTSGameLayer := l_waypointLayer
            l_rtsPlayerLayerInterface.add_1(l_waypointAvancedRTSGameLayer.getWaypointBehavior_0().getWaypoint_0().getSound_0())
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_newWaypointGameNotificationEvent)
            }
            return true
        } else {
            l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_noMoneyGameNotificationEvent)
            }
            return false
        }
    }
    addWayPoint_1(l_layerInterface) {
        l_stickyAssociatedAdvandedRtsLayer := this.f_stickyAssociatedRtsLayer
        l_list := l_stickyAssociatedAdvandedRtsLayer.getWaypointBehavior_0().getOwnedWaypointList_0()
        RTSLayerUtil.getInstance_0().destroyAndClear_1(l_list)
        l_list.add_1(l_layerInterface)
        if (this.f_isPrimaryWaypointCreator) {
            PrimaryWaypointHelper.getInstance_0().setWaypointLayer_1(l_layerInterface)
        }
        this.f_WAYPOINT_EVENT.setRtsLayer_1(l_layerInterface)
        WaypointEventHandlerFactory.getInstance_1(l_layerInterface.getGroupInterface_0()[1]).fireEvent_1(this.f_WAYPOINT_EVENT)
    }
}


