; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class UnitRTSFormInput extends RTSFormInput {
    f_noMoneyGameNotificationEvent := JNull
    f_newUnitGameNotificationEvent := JNull
    static f_DECAL_ID := JNull

    static __New() {
        if (this.Prototype.__Class != "UnitRTSFormInput")
            return
        UnitRTSFormInput.f_DECAL_ID := SmallIntegerSingletonFactory.getInstance_0().getAt_1(23)
    }

    initFields_UnitRTSFormInput() {
    }
    jinit_UnitRTSFormInput_1(l_groupInterface) {
        this.jinit_RTSFormInput_1(l_groupInterface)
        this.initFields_UnitRTSFormInput()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_noMoneyGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_NO_MONEY, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_WHITE, BooleanFactory.getInstance_0().f_FALSE)
        this.f_newUnitGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_NEW_UNIT, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_WHITE, BooleanFactory.getInstance_0().f_FALSE)
        this.getHashtable_0().put_2(WorkWaypoint.f_ID, l_smallIntegerSingletonFactory.getAt_1(50))
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        this.f_noMoneyGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_newUnitGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
    }
    processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex) {
        super.process_1(l_layerManager)
        l_associatedRtsLayer2 := l_associatedRtsLayer
        l_geographicMapCellPositionArea := l_associatedRtsLayer2.f_geographicMapCellPositionAreaBase
        l_geographicMapCellPosition := l_geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition_0()
        this.getHashtable_0().put_2(Layer.f_ID, l_associatedRtsLayer)
        this.getHashtable_0().put_2(UnitRTSFormInput.f_DECAL_ID, (l_rtsPlayerLayerInterface).getDecalBasicColor_0())
        if ((JR.eq(this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1], CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1] := this.getInstance_3(l_layerManager, l_item, l_geographicMapCellPosition)
        } else {
            l_selectedCellPoint := l_geographicMapCellPosition.getPoint_0()
            l_positionedLayer := this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1]
            l_positionedLayer.setPosition_3(l_selectedCellPoint.getX_0(), l_selectedCellPoint.getY_0(), l_positionedLayer.getZP_0())
            l_geographicMapCompositeInterface := l_positionedLayer.f_allBinaryGameLayerManagerP
            l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
            l_positionedLayer.f_geographicMapCellPositionAreaBase.update_1(l_geographicMapInterface)
        }
        l_cellPoint := l_geographicMapCellPosition.getMidPoint_0()
        l_rtsLayer := this.f_newUnconstructedRTSLayerInterfaceArray[l_itemIndex + 1]
        l_rtsLayer.setPosition_3(JR.i32(l_cellPoint.getX_0() - l_rtsLayer.getHalfWidth_0()), JR.i32(l_cellPoint.getY_0() - l_rtsLayer.getHalfHeight_0()), l_rtsLayer.getZP_0())
        this.attemptBuild_5(l_associatedRtsLayer2, l_rtsPlayerLayerInterface, l_layerManager, l_rtsLayer, l_itemIndex)
    }
    attemptBuild_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex) {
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
            l_rtsPlayerLayerInterface.add_1(BuildingSound.getInstance_0())
            l_capital.removeMoney_1(l_cost)
            AssignWaypointsUtil.getInstance_0().set_2(l_layerInterface, l_associatedRtsLayer)
            l_layerManager.appendAt_2(l_layerInterface, PlayersSingletonFactory.f_total)
            l_advancedRTSPlayerLayerInterface := l_rtsPlayerLayerInterface
            l_advancedPlayerOwnedRTSLayers := l_advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0()
            l_advancedPlayerOwnedRTSLayers.addUnit_1(l_layerInterface)
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_newUnitGameNotificationEvent)
            }
        } else {
            l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_noMoneyGameNotificationEvent)
            }
        }
    }
}


