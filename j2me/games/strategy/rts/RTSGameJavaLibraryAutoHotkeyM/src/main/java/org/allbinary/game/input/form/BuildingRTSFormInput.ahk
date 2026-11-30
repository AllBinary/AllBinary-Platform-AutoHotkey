; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class BuildingRTSFormInput extends RTSFormInput {
    f_isUnitProducer := false
    f_buildOnPathGameNotificationEvent := JNull
    f_spotTakenGameNotificationEvent := JNull
    f_selectBuildSpotGameNotificationEvent := JNull
    f_roadCollisionGameNotificationEvent := JNull
    f_noMoneyGameNotificationEvent := JNull
    f_buildingCollisionGameNotificationEvent := JNull
    f_structureToCloseCollisionGameNotificationEvent := JNull
    f_buildingGameNotificationEvent := JNull
    f_mapEdgeGameNotificationEvent := JNull
    f_dropCellPositionHistory := JNull

    initFields_BuildingRTSFormInput() {
        this.f_dropCellPositionHistory := DropCellPositionHistory.getInstance_0()
    }
    jinit_BuildingRTSFormInput_2(l_groupInterface, l_isUnitProducer) {
        this.jinit_RTSFormInput_1(l_groupInterface)
        this.initFields_BuildingRTSFormInput()
        this.f_isUnitProducer := l_isUnitProducer
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_buildOnPathGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_BUILD_ON_PATH, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        this.f_spotTakenGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_SPOT_TAKEN, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        this.f_selectBuildSpotGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_SELECT_BUILD_SPOT, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        this.f_roadCollisionGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_ROAD_COLLISION, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        this.f_noMoneyGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_NO_MONEY, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        this.f_buildingCollisionGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_BUILDING_COLLISION, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        this.f_structureToCloseCollisionGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_STRUCTURE_TO_CLOSE, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        this.f_buildingGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_BUILDING, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        this.f_mapEdgeGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_MAP_EDGE, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        this.f_buildOnPathGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_spotTakenGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_selectBuildSpotGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_roadCollisionGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_noMoneyGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_buildingCollisionGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_structureToCloseCollisionGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_buildingGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_mapEdgeGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
    }
    processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex) {
        super.process_1(l_layerManager)
        this.buildFromMotionInput_4(l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex)
    }
    isPositionBlocked_0() {
        return this.f_dropCellPositionHistory.isCellPositionWithDrop_1(this.getSelectedGeographicCellPosition_0())
    }
    isDemoLocked_1(l_item) {
        l_factoryItem := l_item
        l_layerInterfaceFactoryInterface := l_factoryItem.getLayerInterfaceFactoryInterface_0()
        if ((LockedUtil.getInstance_0().isLocked_0() && l_layerInterfaceFactoryInterface.isDemoLocked_0())) {
            return true
        } else {
            return false
        }
    }
    buildFromMotionInput_4(l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex) {
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3(l_commonStrings.f_START, this, "buildFromMotionInput")
        if ((l_layerManager == JNull)) {
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
        }
        l_geographicMapCompositeInterface := l_layerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        if (this.isDemoLocked_1(l_item)) {
            l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            LockedFeatureNotificationUtil.getInstance_0().fireWithColor_1(l_geographicMapInterface.getForegroundBasicColor_0())
            return
        }
        l_geographicMapCellPosition := this.getSelectedGeographicCellPosition_0()
        if ((!JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            if ((!this.isPositionBlocked_0())) {
                l_geographicMapCellType := l_geographicMapInterface.getCellTypeAt_1(l_geographicMapCellPosition)
                l_raceTrackGeographicMapCellTypeFactory := l_geographicMapInterface.getGeographicMapCellTypeFactory_0()
                if ((!l_raceTrackGeographicMapCellTypeFactory.isPath_1(l_geographicMapCellType))) {
                    if ((JR.eq(this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1], CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
                        this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1] := this.getInstance_3(l_layerManager, l_item, l_geographicMapCellPosition)
                    } else {
                        l_positionedLayer := this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1]
                        l_cellPoint := l_geographicMapCellPosition.getPoint_0()
                        l_positionedLayer.setPosition_3(l_cellPoint.getX_0(), l_cellPoint.getY_0(), l_cellPoint.getZ_0())
                        l_positionedLayer.f_geographicMapCellPositionAreaBase.update_1(l_geographicMapInterface)
                    }
                    l_rtsLayer := this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1]
                    this.attemptBuild_4(l_rtsPlayerLayerInterface, l_layerManager, l_rtsLayer, l_itemIndex)
                } else {
                    l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
                    if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                        GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_buildOnPathGameNotificationEvent)
                    }
                }
            } else {
                l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
                if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_spotTakenGameNotificationEvent)
                }
            }
        } else {
            l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_selectBuildSpotGameNotificationEvent)
            }
        }
    }
    attemptBuild_4(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Layer: ").append_1(StringUtil.getInstance_0().toString_1(l_layerInterface)).toString_0(), this, "attemptBuild")
        l_geographicMapCellPositionArea := l_layerInterface.f_geographicMapCellPositionAreaBase
        l_occupyList := l_geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        if ((!this.isBuildAttemptValid_2(l_rtsPlayerLayerInterface, l_layerInterface))) {
            return false
        }
        l_geographicMapCellType := JNull
        l_index := JR.i32(l_occupyList.size_0() - 1)
        jforN92568 := true
        while ((jforN92568 ? (jforN92568 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_geographicMapCompositeInterface := l_layerManager
            l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
            l_geographicMapCellType := l_geographicMapInterface.getCellTypeAt_1(l_occupyList.get_1(l_index))
            l_raceTrackGeographicMapCellTypeFactory := l_geographicMapInterface.getGeographicMapCellTypeFactory_0()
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
            this.add_3(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface)
            return true
        } else {
            l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_noMoneyGameNotificationEvent)
            }
            return false
        }
    }
    isBuildAttemptValid_2(l_rtsPlayerLayerInterface, l_layerInterface) {
        l_geographicMapCellPositionArea := l_layerInterface.f_geographicMapCellPositionAreaBase
        l_occupyList := l_geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        if (this.f_dropCellPositionHistory.anyCellPositionWithDrop_1(l_occupyList)) {
            l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_buildingCollisionGameNotificationEvent)
            }
            return false
        }
        if ((this.f_isUnitProducer && this.f_dropCellPositionHistory.anyCellPositionWithDrop_1(l_geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0()))) {
            l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_structureToCloseCollisionGameNotificationEvent)
            }
            return false
        } else {
            if (this.isSurroundingCellsOffMap_1(l_layerInterface)) {
                l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
                if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_mapEdgeGameNotificationEvent)
                }
                return false
            }
        }
        return true
    }
    add_3(l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface) {
        l_geographicMapCellPositionArea := l_layerInterface.f_geographicMapCellPositionAreaBase
        l_occupyList := l_geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        this.f_dropCellPositionHistory.addAll_2(l_occupyList, l_layerInterface)
        l_rtsPlayerGameInput := l_rtsPlayerLayerInterface.getPlayerGameInput_0()
        l_rtsPlayerGameInput.setSelectedRTSLayer_2(l_layerInterface, this.getSelectedGeographicCellPosition_0())
        l_layerManager.append_1(l_layerInterface)
        l_rtsPlayerLayerInterface.add_1(BuildingSound.getInstance_0())
        if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
            GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_buildingGameNotificationEvent)
        }
    }
    isSurroundingCellsOffMap_1(l_layerInterface) {
        l_geographicMapCellPositionArea := l_layerInterface.f_geographicMapCellPositionAreaBase
        l_occupyList := l_geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
        l_surroundList := l_geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0()
        l_occupySize := l_occupyList.size_0()
        l_surroundSize := l_surroundList.size_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("occupySize: ")
        l_stringBuffer.appendint_1(l_occupySize)
        l_stringBuffer.append_1(" surroundSize: ")
        l_stringBuffer.appendint_1(l_surroundSize)
        l_stringBuffer.append_1(" surroundList: ")
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(l_surroundList))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "isSurroundingCellsOffMap")
        l_isSurroundOffMap := false
        if (((l_occupySize == 1) && (l_surroundSize != 8))) {
            l_isSurroundOffMap := true
        } else if (((l_occupySize == 4) && (l_surroundSize != 12))) {
            l_isSurroundOffMap := true
        }
        if (((l_occupySize == 0) || l_isSurroundOffMap)) {
            return true
        } else {
            return false
        }
    }
}


