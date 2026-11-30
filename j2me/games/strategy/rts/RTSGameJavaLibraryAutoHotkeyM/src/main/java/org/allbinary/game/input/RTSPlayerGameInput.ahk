; Generated Code Do Not Modify
; package org.allbinary.game.input

class RTSPlayerGameInput extends PlayerGameInput {
    f_inputProcessorArray := JNull
    f_removeInputProcessorArray := JNull
    f_inputList := JNull
    f_isSingleKeyProcessing := false
    f_gameCanvas := JNull
    f_motionGestureInputList := JNull
    f_scrollPlayerGameInput := JNull
    f_selectedRTSLayerPlayerGameInput := JNull
    f_towerInfoPaintable := JNull
    f_rtsPlayerLayerInterface := JNull
    f_layerPositionFinderInterface := JNull
    f_selectedRtsFormInput := JNull

    initFields_RTSPlayerGameInput() {
        this.f_inputProcessorArray := JR.newArray(InputFactory.getInstance_0().f_MAX, JNull)
        this.f_removeInputProcessorArray := JR.newArray(InputFactory.getInstance_0().f_MAX, JNull)
        this.f_isSingleKeyProcessing := (Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().f_SINGLE_KEY_REPEAT_PRESS) || Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().f_SINGLE_KEY_PRESS))
        this.f_motionGestureInputList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_selectedRtsFormInput := NullRTSFormInputFactory.getInstance_0()
    }
    jinit_RTSPlayerGameInput_7(l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface) {
        this.jinit_PlayerGameInput_3(l_inputList, BasicArrayListD().jinit_BasicArrayListD_0(), l_playerInputId)
        this.initFields_RTSPlayerGameInput()
        this.initInputProcessors_0()
        this.f_gameCanvas := l_gameCanvas
        this.f_inputList := l_inputList
        this.f_towerInfoPaintable := l_towerInfoPaintable
        this.f_rtsPlayerLayerInterface := l_rtsPlayerLayerInterface
        this.f_selectedRTSLayerPlayerGameInput := SelectedRTSLayersPlayerGameInput().jinit_SelectedRTSLayersPlayerGameInput_5(this.getRTSLayerInfoPaintable_0(), this.getRtsPlayerLayerInterface_0(), this.f_inputList, l_playerInputId, l_selectRTSLayerVisitorFactoryInterface)
        if ((!JR.eq(this.f_rtsPlayerLayerInterface, NullRTSLayer.f_NULL_RTS_LAYER))) {
            this.setSelectedRtsFormInput_1(this.f_rtsPlayerLayerInterface.getRTSFormInput_0())
        }
        l_geographicMapCompositeInterface := this.f_gameCanvas.getLayerManager_0()
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        this.f_scrollPlayerGameInput := ScrollMapPlayerGameInput().jinit_ScrollMapPlayerGameInput_3(l_geographicMapInterface, this.f_inputList, l_playerInputId)
        this.f_layerPositionFinderInterface := l_layerPositionFinderInterface
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        this.f_selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        if ((!JR.eq(this.f_selectedRtsFormInput, NullRTSFormInputFactory.getInstance_0()))) {
            this.f_selectedRtsFormInput.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        }
    }
    onDisplayChangeEvent_1(l_displayChangeEvent) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "onDisplayChangeEvent")
            this.getRTSLayerInfoPaintable_0().update_0()
        } catch Any as jcaughtN96382e {
            jcaughtN96382 := JR.caught(jcaughtN96382e)
            if (JR.instanceOf(jcaughtN96382, "Exception")) {
                l_e := jcaughtN96382
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onDisplayChangeEvent", l_e)
            } else {
                throw jcaughtN96382
            }
        }
    }
    left_0() {
        this.f_rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0().processInputKey_1(Canvas.f_LEFT)
    }
    right_0() {
        this.f_rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0().processInputKey_1(Canvas.f_RIGHT)
    }
    initInputProcessors_0() {
        this.f_inputProcessorArray[Canvas.f_LEFT + 1] := RTSPlayerLeftGameInputProcessor().jinit_RTSPlayerLeftGameInputProcessor_1(this)
        this.f_inputProcessorArray[Canvas.f_KEY_NUM0 + 1] := this.f_inputProcessorArray[Canvas.f_LEFT + 1]
        this.f_inputProcessorArray[Canvas.f_RIGHT + 1] := RTSPlayerRightGameInputProcessor().jinit_RTSPlayerRightGameInputProcessor_1(this)
        this.f_inputProcessorArray[Canvas.f_KEY_POUND + 1] := this.f_inputProcessorArray[Canvas.f_RIGHT + 1]
        this.f_removeInputProcessorArray[Canvas.f_KEY_NUM1 + 1] := RTSPlayerFireGameInputProcessor().jinit_RTSPlayerFireGameInputProcessor_1(this)
        this.f_removeInputProcessorArray[Canvas.f_KEY_NUM3 + 1] := this.f_removeInputProcessorArray[Canvas.f_KEY_NUM1 + 1]
        this.f_removeInputProcessorArray[Canvas.f_KEY_NUM3 + 1] := this.f_removeInputProcessorArray[Canvas.f_KEY_NUM1 + 1]
        this.f_removeInputProcessorArray[Canvas.f_LEFT + 1] := this.f_removeInputProcessorArray[Canvas.f_KEY_NUM1 + 1]
        this.f_removeInputProcessorArray[Canvas.f_RIGHT + 1] := this.f_removeInputProcessorArray[Canvas.f_KEY_NUM1 + 1]
        this.f_removeInputProcessorArray[Canvas.f_KEY_NUM0 + 1] := this.f_removeInputProcessorArray[Canvas.f_KEY_NUM1 + 1]
        this.f_removeInputProcessorArray[Canvas.f_KEY_POUND + 1] := this.f_removeInputProcessorArray[Canvas.f_KEY_NUM1 + 1]
        GameInputProcessorUtil.init_1(this.f_inputProcessorArray)
        GameInputProcessorUtil.init_1(this.f_removeInputProcessorArray)
    }
    processInput_1(l_layerManager) {
        try {
            this.processMotionInput_1(l_layerManager)
            l_size := this.f_inputList.size_0()
            l_key := 0
            l_index := 0
            jforN97718 := true
            while ((jforN97718 ? (jforN97718 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_gameKeyEvent := this.f_inputList.get_1(l_index)
                l_key := l_gameKeyEvent.getKey_0()
                this.getScrollPlayerGameInput_0().processInputKey_1(l_key)
                this.getSelectedBuildingPlayerGameInput_0().processInputKey_1(l_key)
                this.f_inputProcessorArray[l_key + 1].processEvent_2(l_layerManager, l_gameKeyEvent)
                this.f_removeInputProcessorArray[l_key + 1].processEvent_2(l_layerManager, l_gameKeyEvent)
            }
            if (this.isIsSingleKeyProcessing_0()) {
                this.clear_0()
            } else {
                this.update_0()
            }
        } catch Any as jcaughtN97615e {
            jcaughtN97615 := JR.caught(jcaughtN97615e)
            if (JR.instanceOf(jcaughtN97615, "Exception")) {
                l_e := jcaughtN97615
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_PROCESS_INPUT, l_e)
            } else {
                throw jcaughtN97615
            }
        }
    }
    processMotionInput_1(l_layerManager) {
    }
    select_1(l_motionGestureEvent) {
        l_point := l_motionGestureEvent.getCurrentPoint_0()
        l_geographicMapCompositeInterface := this.f_gameCanvas.getLayerManager_0()
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        l_allBinaryTiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_x := JR.i32(l_point.getX_0() + l_allBinaryTiledLayer.getXP_0())
        l_y := JR.i32(l_point.getY_0() + l_allBinaryTiledLayer.getYP_0())
        l_geographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXYNoThrow_2(l_x, l_y)
        if ((!JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            SecondaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
            l_layer := this.f_layerPositionFinderInterface.getLayerInterface_1(l_geographicMapCellPosition)
            if ((JR.eq(l_layer, AllBinaryLayer.f_NULL_ALLBINARY_LAYER))) {
                l_layer := CollidableDestroyableDamageableLayer.getNullInstance_0()
            } else {
                l_geographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXY_2(l_layer.getXP_0(), l_layer.getYP_0())
            }
            l_foundRTSLayer := l_layer
            this.setSelectedRTSLayer_2(l_foundRTSLayer, l_geographicMapCellPosition)
        } else {
            l_commonLabels := CommonLabels.getInstance_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Off Of Map -").append_1(l_commonLabels.f_WIDTH_LABEL).appendint_1(l_allBinaryTiledLayer.getWidth_0()).append_1(l_commonLabels.f_HEIGHT_LABEL).appendint_1(l_allBinaryTiledLayer.getHeight_0()).toString_0(), this, "select")
        }
    }
    setSelectedRTSLayer_2(l_rtsLayer, l_geographicMapCellPosition) {
        this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(l_rtsLayer)
    }
    paint_1(l_graphics) {
        l_geographicMapCellPosition := this.getSelectedRtsFormInput_0().getSelectedGeographicCellPosition_0()
        l_geographicMapCompositeInterface := this.f_gameCanvas.getLayerManager_0()
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        l_allBinaryTiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_graphics.setColor_1(BasicColorFactory.getInstance_0().f_GREEN.intValue_0())
        l_list := this.getSelectedBuildingPlayerGameInput_0().getPaintSelectedRTSLayersList_0()
        l_width := 0
        l_height := 0
        if ((l_list.size_0() > 0)) {
            l_index := JR.i32(l_list.size_0() - 1)
            jforN100251 := true
            while ((jforN100251 ? (jforN100251 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_rtsLayer := l_list.get_1(l_index)
                l_width := l_rtsLayer.getWidth_0()
                l_height := l_rtsLayer.getHeight_0()
                l_graphics.drawRect_4(JR.i32(l_rtsLayer.getXP_0() - l_allBinaryTiledLayer.getXP_0()), JR.i32(l_rtsLayer.getYP_0() - l_allBinaryTiledLayer.getYP_0()), l_width, l_height)
            }
        } else if ((!JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            l_point := l_geographicMapCellPosition.getPoint_0()
            l_width := l_allBinaryTiledLayer.getCellWidth_0()
            l_height := l_allBinaryTiledLayer.getCellHeight_0()
            l_graphics.drawRect_4(JR.i32(l_point.getX_0() - l_allBinaryTiledLayer.getXP_0()), JR.i32(l_point.getY_0() - l_allBinaryTiledLayer.getYP_0()), l_width, l_height)
        }
    }
    updatePaintable_0() {
    }
    getSelectedBuildingPlayerGameInput_0() {
        return this.f_selectedRTSLayerPlayerGameInput
    }
    getSelectedRtsFormInput_0() {
        return this.f_selectedRtsFormInput
    }
    setSelectedRtsFormInput_1(l_selectedRtsFormInput) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("RTSFormInput: ").append_1(StringUtil.getInstance_0().toString_1(l_selectedRtsFormInput)).toString_0(), this, "setSelectedRtsFormInput")
        this.f_selectedRtsFormInput := l_selectedRtsFormInput
    }
    getRtsPlayerLayerInterface_0() {
        return this.f_rtsPlayerLayerInterface
    }
    getRTSLayerInfoPaintable_0() {
        return this.f_towerInfoPaintable
    }
    getMotionGestureInputList_0() {
        return this.f_motionGestureInputList
    }
    getGameCanvas_0() {
        return this.f_gameCanvas
    }
    isIsSingleKeyProcessing_0() {
        return this.f_isSingleKeyProcessing
    }
    getScrollPlayerGameInput_0() {
        return this.f_scrollPlayerGameInput
    }
}


