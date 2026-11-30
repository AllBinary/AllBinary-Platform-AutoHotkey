; Generated Code Do Not Modify
; package org.allbinary.game.input

class SelectedRTSLayersPlayerGameInput extends PlayerGameInput {
    f_inputProcessorArray := JNull
    f_list := JNull
    f_isSingleKeyProcessing := false
    f_selectedRTSLayersList := JNull
    f_preSelectedRTSLayersList := JNull
    f_paintSelectedRTSLayersList := JNull
    f_rtsPlayerLayerInterface := JNull
    f_selectRTSLayerVisitorInterface := JNull
    f_upgradeGameNotificationEvent := JNull
    f_noMoneyGameNotificationEvent := JNull
    f_downgradeGameNotificationEvent := JNull

    initFields_SelectedRTSLayersPlayerGameInput() {
        this.f_inputProcessorArray := JR.newArray(InputFactory.getInstance_0().f_MAX, JNull)
        this.f_isSingleKeyProcessing := (Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().f_SINGLE_KEY_REPEAT_PRESS) || Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().f_SINGLE_KEY_PRESS))
        this.f_selectedRTSLayersList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_preSelectedRTSLayersList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_paintSelectedRTSLayersList := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    }
    jinit_SelectedRTSLayersPlayerGameInput_5(l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_list, l_playerInputId, l_selectRTSLayerVisitorFactoryInterface) {
        this.jinit_PlayerGameInput_3(l_list, BasicArrayListD().jinit_BasicArrayListD_0(), l_playerInputId)
        this.initFields_SelectedRTSLayersPlayerGameInput()
        this.initInputProcessors_0()
        this.f_rtsPlayerLayerInterface := l_rtsPlayerLayerInterface
        this.f_list := l_list
        this.f_selectRTSLayerVisitorInterface := l_selectRTSLayerVisitorFactoryInterface.create_1(this)
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_upgradeGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_UPGRADE, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        this.f_noMoneyGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_NO_MONEY, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        this.f_downgradeGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_DOWNGRADE, l_smallIntegerSingletonFactory.getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        this.f_upgradeGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_noMoneyGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
        this.f_downgradeGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
    }
    isSelected_1(l_rtsLayer) {
        if (this.f_selectedRTSLayersList.contains_1(l_rtsLayer)) {
            return true
        } else {
            return false
        }
    }
    upgrade_0() {
        l_anyChanged := false
        l_index := JR.i32(this.f_selectedRTSLayersList.size_0() - 1)
        jforN90788 := true
        while ((jforN90788 ? (jforN90788 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_rtsLayer := this.f_selectedRTSLayersList.get_1(l_index)
            if (l_rtsLayer.isUpgradeable_0()) {
                l_capital := this.f_rtsPlayerLayerInterface.getCapital_0()
                l_upgradeCost := l_rtsLayer.getUpgradeCost_0()
                if ((l_upgradeCost <= l_capital.getTotalMoney_0())) {
                    l_anyChanged := true
                    this.f_rtsPlayerLayerInterface.add_1(UpgradeSound.getInstance_0())
                    l_rtsLayer.upgrade_0()
                    l_capital.removeMoney_1(l_upgradeCost)
                    if ((!this.f_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                        GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_upgradeGameNotificationEvent)
                    }
                } else {
                    this.f_rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
                    if ((!this.f_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                        GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_noMoneyGameNotificationEvent)
                    }
                }
            }
        }
        if (l_anyChanged) {
            l_rtsPlayerGameInput := (this.f_rtsPlayerLayerInterface.getPlayerGameInput_0())
            l_rtsPlayerGameInput.updatePaintable_0()
        }
    }
    downgrade_0() {
        l_anyChanged := false
        l_index := this.f_selectedRTSLayersList.size_0()
        while ((((--l_index) >= 0))) {
            l_rtsLayer := this.f_selectedRTSLayersList.get_1(l_index)
            if (l_rtsLayer.isDowngradeable_0()) {
                l_anyChanged := true
                this.f_rtsPlayerLayerInterface.add_1(DowngradeSound.getInstance_0())
                l_downgradeCost := l_rtsLayer.getDowngradeCost_0()
                l_rtsLayer.downgrade_0()
                l_capital := this.f_rtsPlayerLayerInterface.getCapital_0()
                l_capital.addMoney_1(l_downgradeCost)
                if ((!this.f_rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0())) {
                    GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_downgradeGameNotificationEvent)
                }
            }
        }
        if (l_anyChanged) {
            l_rtsPlayerGameInput := (this.f_rtsPlayerLayerInterface.getPlayerGameInput_0())
            l_rtsPlayerGameInput.updatePaintable_0()
        }
    }
    initInputProcessors_0() {
        this.f_inputProcessorArray[Canvas.f_KEY_NUM1 + 1] := SelectedRTSLayersPlayerUpgradeGameInputProcessor().jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor_1(this)
        this.f_inputProcessorArray[Canvas.f_KEY_NUM3 + 1] := SelectedRTSLayersPlayerDowngradeGameInputProcessor().jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1(this)
        GameInputProcessorUtil.init_1(this.f_inputProcessorArray)
    }
    processInputKey_1(l_key) {
        if ((this.f_selectedRTSLayersList != JNull)) {
            this.f_inputProcessorArray[l_key + 1].processEvent_2(AllBinaryGameLayerManager.getNullInstance_0(), GameKeyEvent.f_NONE)
        }
    }
    processInput_1(l_layerManager) {
        try {
            l_size := this.f_list.size_0()
            l_key := 0
            l_index := 0
            jforN92609 := true
            while ((jforN92609 ? (jforN92609 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_gameKeyEvent := this.f_list.get_1(l_index)
                l_key := l_gameKeyEvent.getKey_0()
                this.processInputKey_1(l_key)
            }
            if (this.f_isSingleKeyProcessing) {
                this.clear_0()
            } else {
                this.update_0()
            }
        } catch Any as jcaughtN92532e {
            jcaughtN92532 := JR.caught(jcaughtN92532e)
            if (JR.instanceOf(jcaughtN92532, "Exception")) {
                l_e := jcaughtN92532
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_PROCESS_INPUT, l_e)
            } else {
                throw jcaughtN92532
            }
        }
    }
    getSelectedBasicArrayList_0() {
        return this.f_selectedRTSLayersList
    }
    addSelectedRTSLayer_1(l_selectedLayer) {
        this.f_paintSelectedRTSLayersList := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        if ((JR.eq(l_selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            this.deselectAll_0()
            this.f_selectedRTSLayersList.clear_0()
        } else {
            if ((!this.f_selectedRTSLayersList.contains_1(l_selectedLayer))) {
                this.f_selectedRTSLayersList.add_1(l_selectedLayer)
            }
        }
        this.f_paintSelectedRTSLayersList := this.f_selectedRTSLayersList
    }
    setSelectedRTSLayer_1(l_selectedLayer) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Selected Layer: ")
        if ((l_selectedLayer != JNull)) {
            l_stringBuffer.append_1(l_selectedLayer.getName_0())
        }
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "setSelectedRTSLayer")
        this.f_paintSelectedRTSLayersList := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
        this.f_selectRTSLayerVisitorInterface.visit_1(l_selectedLayer)
        this.deselectAll_0()
        if ((this.f_selectedRTSLayersList.size_0() > 0)) {
            this.getPreSelectedRTSLayersList_0().clear_0()
            l_tempList := this.getPreSelectedRTSLayersList_0()
            this.f_preSelectedRTSLayersList := this.f_selectedRTSLayersList
            this.f_selectedRTSLayersList := l_tempList
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Preselected: ").append_1(this.f_preSelectedRTSLayersList.toString_0()).toString_0(), this, "setSelectedRTSLayer")
        }
        if ((!JR.eq(l_selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            this.f_selectedRTSLayersList.add_1(l_selectedLayer)
        }
        this.f_paintSelectedRTSLayersList := this.f_selectedRTSLayersList
    }
    getLastSelectedRtsLayer_0() {
        if (this.isAnyRTSLayerSelected_0()) {
            return this.f_selectedRTSLayersList.get_1(JR.i32(this.f_selectedRTSLayersList.size_0() - 1))
        } else {
            return CollidableDestroyableDamageableLayer.getNullInstance_0()
        }
    }
    selectAllPreselected_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Select all Preselected: ")
        l_stringBuffer.append_1(this.f_preSelectedRTSLayersList.toString_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selectAllPreselected")
        l_index := JR.i32(this.f_preSelectedRTSLayersList.size_0() - 1)
        jforN94390 := true
        while ((jforN94390 ? (jforN94390 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_rtsLayer := this.f_preSelectedRTSLayersList.get_1(l_index)
            l_rtsLayer.select_0()
        }
    }
    deselectAllPreselected_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Deselect all Preselected: ")
        l_stringBuffer.append_1(this.f_preSelectedRTSLayersList.toString_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "deselectAllPreselected")
        l_index := JR.i32(this.f_preSelectedRTSLayersList.size_0() - 1)
        jforN94763 := true
        while ((jforN94763 ? (jforN94763 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_rtsLayer := this.f_preSelectedRTSLayersList.get_1(l_index)
            l_rtsLayer.deselect_0()
        }
        this.f_preSelectedRTSLayersList.clear_0()
    }
    deselectAll_0() {
        l_index := JR.i32(this.f_selectedRTSLayersList.size_0() - 1)
        jforN94995 := true
        while ((jforN94995 ? (jforN94995 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_rtsLayer := this.f_selectedRTSLayersList.get_1(l_index)
            l_rtsLayer.deselect_0()
        }
    }
    isAnyRTSLayerSelected_0() {
        if ((this.f_selectedRTSLayersList.size_0() == 0)) {
            return false
        }
        return true
    }
    getPaintSelectedRTSLayersList_0() {
        return this.f_paintSelectedRTSLayersList
    }
    getPreSelectedRTSLayersList_0() {
        return this.f_preSelectedRTSLayersList
    }
}


