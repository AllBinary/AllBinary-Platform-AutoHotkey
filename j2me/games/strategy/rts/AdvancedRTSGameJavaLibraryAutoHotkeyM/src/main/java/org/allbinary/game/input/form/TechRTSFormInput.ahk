; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class TechRTSFormInput extends RTSFormInput {
    f_EVENT := JNull
    f_noMoneyGameNotificationEvent := JNull

    initFields_TechRTSFormInput() {
        this.f_EVENT := AllBinaryEventObject().jinit_AllBinaryEventObject_1(this)
    }
    jinit_TechRTSFormInput_1(l_groupInterface) {
        this.jinit_RTSFormInput_1(l_groupInterface)
        this.initFields_TechRTSFormInput()
        l_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_noMoneyGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_NO_MONEY, SmallIntegerSingletonFactory.getInstance_0().getAt_1(2), l_basicColorFactory.f_WHITE, BooleanFactory.getInstance_0().f_FALSE)
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        this.f_noMoneyGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
    }
    processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex) {
        super.process_1(l_layerManager)
        l_commonStrings := CommonStrings.getInstance_0()
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_technologyRTSInterfaceImageItem := l_item
        l_rtsInterface := l_technologyRTSInterfaceImageItem.getRtsInterface_0()
        this.f_logUtil.putF_3(l_stringMaker.append_1("isUpgradeable: ").appendboolean_1(l_rtsInterface.isUpgradeable_0()).toString_0(), this, l_commonStrings.f_PROCESS)
        if (l_rtsInterface.isUpgradeable_0()) {
            l_cost := l_rtsInterface.getUpgradeCost_0()
            l_capital := l_rtsPlayerLayerInterface.getCapital_0()
            l_stringMaker.delete_2(0, l_stringMaker.length_0())
            this.f_logUtil.putF_3(l_stringMaker.appendint_1(l_cost).append_1("<=").appendint_1(l_capital.getTotalMoney_0()).toString_0(), this, l_commonStrings.f_PROCESS)
            if ((l_cost <= l_capital.getTotalMoney_0())) {
                l_rtsPlayerLayerInterface.add_1(BuildingSound.getInstance_0())
                l_capital.removeMoney_1(l_cost)
                l_rtsInterface.upgrade_0()
                l_technologyRTSInterfaceImageItem.update_0()
                TechEventHandler.getInstance_0().fireEvent_1(this.f_EVENT)
            } else {
                l_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
                if ((!l_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_noMoneyGameNotificationEvent)
                }
            }
        }
    }
}


