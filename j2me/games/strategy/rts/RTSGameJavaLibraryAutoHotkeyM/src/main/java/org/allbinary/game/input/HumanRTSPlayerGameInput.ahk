; Generated Code Do Not Modify
; package org.allbinary.game.input

class HumanRTSPlayerGameInput extends RTSPlayerGameInput {
    static jinterfaces := " BaseMotionGestureEventListener "
    f_isDragging := false
    f_gameStateFactory := JNull
    f_rectangleCollisionUtil := JNull
    f_touchMotionGestureFactory := JNull
    f_PRESSED := JNull
    f_RELEASED := JNull
    f_touchButtonsBuilderFactory := JNull
    f_notYoursGameNotificationEvent := JNull
    f_selectedRtsLayer := JNull
    f_startPoint := JNull
    f_endPoint := JNull
    f_POSSIBLE := JNull
    f_AT := JNull
    f_METHOD := JNull
    f_ADDING := JNull
    f_SPACE := JNull
    f_multiSelectPaintable := JNull

    initFields_HumanRTSPlayerGameInput() {
        this.f_isDragging := false
        this.f_gameStateFactory := GameStateFactory.getInstance_0()
        this.f_rectangleCollisionUtil := RectangleCollisionUtil.getInstance_0()
        this.f_touchMotionGestureFactory := TouchMotionGestureFactory.getInstance_0()
        this.f_PRESSED := this.f_touchMotionGestureFactory.f_PRESSED
        this.f_RELEASED := this.f_touchMotionGestureFactory.f_RELEASED
        this.f_selectedRtsLayer := CollidableDestroyableDamageableLayer.getNullInstance_0()
        this.f_startPoint := PointFactory.getInstance_0().f_ZERO_ZERO
        this.f_endPoint := PointFactory.getInstance_0().f_ZERO_ZERO
        this.f_POSSIBLE := "Possible: "
        this.f_AT := "At: "
        this.f_METHOD := "makeSelection"
        this.f_ADDING := "Adding: "
        this.f_SPACE := CommonSeps.getInstance_0().f_SPACE
        this.f_multiSelectPaintable := MultiSelectPaintable().jinit_MultiSelectPaintable_0()
    }
    jinit_HumanRTSPlayerGameInput_8(l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface, l_touchButtonsBuilderFactory) {
        this.jinit_RTSPlayerGameInput_7(l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface)
        this.initFields_HumanRTSPlayerGameInput()
        this.f_touchButtonsBuilderFactory := l_touchButtonsBuilderFactory
        l_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_notYoursGameNotificationEvent := GameNotificationEvent().jinit_GameNotificationEvent_5(this, RTSGameStrings.getInstance_0().f_NOT_YOURS, SmallIntegerSingletonFactory.getInstance_0().getAt_1(2), l_basicColorFactory.f_PINK, BooleanFactory.getInstance_0().f_FALSE)
        BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(this)
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        this.f_notYoursGameNotificationEvent.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
    }
    processDraggingMotionInput_1(l_layerManager) {
        l_motionGestureEvent := this.getMotionGestureInputList_0().get_1(JR.i32(this.getMotionGestureInputList_0().size_0() - 1))
        l_motionGestureInput := l_motionGestureEvent.getMotionGesture_0()
        l_rtsFormInput := this.getSelectedRtsFormInput_0()
        if ((JR.eq(l_motionGestureInput, this.f_PRESSED))) {
            l_point := l_motionGestureEvent.getCurrentPoint_0()
            if (this.getRtsPlayerLayerInterface_0().getCurrentScrollSelectionForm_0().isInForm_1(l_point)) {
                this.f_isDragging := l_rtsFormInput.processSticky_4(this.getSelectedRtsLayer_0(), this.getRtsPlayerLayerInterface_0(), l_layerManager, l_point)
            }
        } else if ((JR.eq(l_motionGestureInput, this.f_RELEASED))) {
            l_point := l_motionGestureEvent.getCurrentPoint_0()
            if (this.getRtsPlayerLayerInterface_0().getCurrentScrollSelectionForm_0().isInForm_1(l_point)) {
                l_rtsFormInput.processAtPoint_4(this.getSelectedRtsLayer_0(), this.getRtsPlayerLayerInterface_0(), l_layerManager, l_point)
            } else if (l_rtsFormInput.isStickyItemSelected_0()) {
                l_previousRtsFormInput := l_rtsFormInput
                this.select_1(l_motionGestureEvent)
                this.getSelectedBuildingPlayerGameInput_0().selectAllPreselected_0()
                l_previousRtsFormInput.processAtPoint_4(this.getSelectedRtsLayer_0(), this.getRtsPlayerLayerInterface_0(), l_layerManager, l_point)
                this.getSelectedBuildingPlayerGameInput_0().deselectAllPreselected_0()
            } else {
                this.select_1(l_motionGestureEvent)
            }
            l_rtsFormInput.setStickyItemSelected_1(false)
            l_rtsFormInput.setSelectedStickyItem_1(ABCustomItem.getNullInstance_0())
            l_rtsFormInput.setSelectedStickyItemIndex_1(JR.i32(-(1)))
            return true
        }
        return false
    }
    makeSelection_0() {
        l_rtsLayerList := this.getRtsPlayerLayerInterface_0().getPlayerOwnedRTSLayers_0().f_rtsLayerList
        l_rectX1 := this.f_startPoint.getX_0()
        l_rectY1 := this.f_startPoint.getY_0()
        l_rectX2 := this.f_endPoint.getX_0()
        l_rectY2 := this.f_endPoint.getY_0()
        if ((l_rectX1 > l_rectX2)) {
            l_rectX2 := l_rectX1
            l_rectX1 := this.f_endPoint.getX_0()
        }
        if ((l_rectY1 > l_rectY2)) {
            l_rectY2 := l_rectY1
            l_rectY1 := this.f_endPoint.getY_0()
        }
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_AT)
        l_stringBuffer.appendint_1(l_rectX1)
        l_stringBuffer.append_1(this.f_SPACE)
        l_stringBuffer.appendint_1(l_rectY1)
        l_stringBuffer.append_1(this.f_SPACE)
        l_stringBuffer.appendint_1(l_rectX2)
        l_stringBuffer.append_1(this.f_SPACE)
        l_stringBuffer.appendint_1(l_rectY2)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD)
        l_rtsLayer := JNull
        l_index := JR.i32(l_rtsLayerList.size_0() - 1)
        jforN100896 := true
        while ((jforN100896 ? (jforN100896 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_rtsLayer := l_rtsLayerList.get_1(l_index)
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_viewPosition := l_rtsLayer.getViewPosition_0()
            l_stringBuffer.append_1(this.f_POSSIBLE)
            l_stringBuffer.append_1(l_rtsLayer.getName_0())
            l_stringBuffer.append_1(this.f_SPACE)
            l_stringBuffer.append_1(this.f_AT)
            l_stringBuffer.appendint_1((JR.i32(l_viewPosition.getX_0() + l_rtsLayer.getHalfWidth_0())))
            l_stringBuffer.append_1(this.f_SPACE)
            l_stringBuffer.appendint_1((JR.i32(l_viewPosition.getY_0() + l_rtsLayer.getHalfHeight_0())))
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_METHOD)
            if (this.f_rectangleCollisionUtil.isInside_6(l_rectX1, l_rectY1, l_rectX2, l_rectY2, JR.i32(l_viewPosition.getX_0() + l_rtsLayer.getHalfWidth_0()), JR.i32(l_viewPosition.getY_0() + l_rtsLayer.getHalfHeight_0()))) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_ADDING).append_1(l_rtsLayer.getName_0()).toString_0(), this, this.f_METHOD)
                l_rtsLayer.select_0()
                this.getSelectedBuildingPlayerGameInput_0().addSelectedRTSLayer_1(l_rtsLayer)
            }
        }
        l_gameLayer := this.getSelectedBuildingPlayerGameInput_0().getLastSelectedRtsLayer_0()
        if ((!JR.eq(l_gameLayer, CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            l_lastRTSLayer := l_gameLayer
            if ((!JR.eq(l_lastRTSLayer.getScrollSelectionForm_0(), ScrollSelectionForm.getNullScrollSelectionForm_0()))) {
                this.updateForm_2(l_lastRTSLayer.getScrollSelectionForm_0(), l_lastRTSLayer.getRTSFormInput_0())
                this.setSelectedRtsLayer_1(l_lastRTSLayer)
            }
        }
        this.updatePaintable_0()
    }
    processSelectionBoxMotionInput_1(l_layerManager) {
        l_index := JR.i32(this.getMotionGestureInputList_0().size_0() - 1)
        jforN102113 := true
        while ((jforN102113 ? (jforN102113 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_motionGestureEvent := this.getMotionGestureInputList_0().get_1(l_index)
            l_motionGestureInput := l_motionGestureEvent.getMotionGesture_0()
            l_point := l_motionGestureEvent.getCurrentPoint_0()
            if ((JR.eq(l_motionGestureInput, this.f_touchMotionGestureFactory.f_PRESSED))) {
                this.f_startPoint := l_point
                this.f_endPoint := l_point
            } else if ((JR.eq(l_motionGestureInput, this.f_touchMotionGestureFactory.f_RELEASED))) {
                this.f_endPoint := l_point
                this.makeSelection_0()
                this.f_startPoint := PointFactory.getInstance_0().f_ZERO_ZERO
                this.f_endPoint := PointFactory.getInstance_0().f_ZERO_ZERO
            } else {
                this.f_endPoint := l_point
            }
        }
    }
    processMotionInput_1(l_layerManager) {
        if ((this.getMotionGestureInputList_0().size_0() > 0)) {
            l_endDrag := this.processDraggingMotionInput_1(l_layerManager)
            if ((!this.f_isDragging)) {
                this.processSelectionBoxMotionInput_1(l_layerManager)
            }
            if (l_endDrag) {
                this.f_isDragging := false
            }
        }
        this.getMotionGestureInputList_0().clear_0()
    }
    setSelectedRtsFormInput_1(l_selectedRtsFormInput) {
        l_logUtil := LogUtil.getInstance_0()
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START).append_1(StringUtil.getInstance_0().toString_1(l_selectedRtsFormInput)).toString_0(), this, "setSelectedRtsFormInput")
        super.setSelectedRtsFormInput_1(l_selectedRtsFormInput)
        this.setSelectedRtsLayer_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
    }
    updateFormForLayer_1(l_rtsLayer) {
        l_scrollSelectionForm := l_rtsLayer.getScrollSelectionForm_0()
        if (((!JR.eq(l_scrollSelectionForm, ScrollSelectionForm.getNullScrollSelectionForm_0())) && (JR.eq(this.getRtsPlayerLayerInterface_0().getGroupInterface_0()[1], l_rtsLayer.getGroupInterface_0()[1])))) {
            this.updateForm_2(l_scrollSelectionForm, l_rtsLayer.getRTSFormInput_0())
            this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
            this.setSelectedRtsLayer_1(l_rtsLayer)
        } else {
            this.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(this.getRtsPlayerLayerInterface_0().getBuildingScrollSelectionForm_0())
            this.setSelectedRtsFormInput_1(this.getRtsPlayerLayerInterface_0().getRTSFormInput_0())
            this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
        }
    }
    updateForm_2(l_scrollSelectionForm, l_rtfFormInput) {
        this.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(l_scrollSelectionForm)
        this.setSelectedRtsFormInput_1(l_rtfFormInput)
    }
    setSelectedRTSLayer_2(l_rtSLayer, l_geographicMapCellPosition) {
        if (((!JR.eq(l_rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance_0())) && (!JR.eq(this.getRtsPlayerLayerInterface_0().getGroupInterface_0()[1], l_rtSLayer.getGroupInterface_0()[1])))) {
            this.getRtsPlayerLayerInterface_0().add_1(ErrorSound.getInstance_0())
            GameNotificationEventHandler.getInstance_0().fireEvent_1(this.f_notYoursGameNotificationEvent)
            return
        }
        l_gameCanvas := this.getGameCanvas_0()
        if ((!JR.eq(l_rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            this.getRtsPlayerLayerInterface_0().add_1(SelectBuildingSound.getInstance_0())
            l_rtsLayer := l_rtSLayer
            l_rtsLayer.select_0()
            this.updateFormForLayer_1(l_rtsLayer)
            if ((JR.eq(l_gameCanvas.getGameState_0(), this.f_gameStateFactory.f_PLAYING_GAME_STATE))) {
                if (l_rtsLayer.isSelfUpgradeable_0()) {
                    l_gameCanvas.updateCurrentTouchInputFactory_1(RTSTouchButtonsBuilder().jinit_RTSTouchButtonsBuilder_0())
                } else {
                    l_gameCanvas.updateCurrentTouchInputFactory_1(NoBuildingSelectedTouchButtonsBuilder().jinit_NoBuildingSelectedTouchButtonsBuilder_0())
                }
            } else {
                l_endLevelTouchButtonsBuilder := EndLevelTouchButtonsBuilder().jinit_EndLevelTouchButtonsBuilder_0()
                if ((this.f_touchButtonsBuilderFactory != JNull)) {
                    l_endLevelTouchButtonsBuilder.add_1(this.f_touchButtonsBuilderFactory.getInstance_0())
                }
                l_gameCanvas.updateCurrentTouchInputFactory_1(l_endLevelTouchButtonsBuilder)
            }
        } else {
            this.f_logUtil.putF_3("Set Player Default Form", this, "setSelectedRTSLayer")
            this.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(this.getRtsPlayerLayerInterface_0().getBuildingScrollSelectionForm_0())
            this.setSelectedRtsFormInput_1(this.getRtsPlayerLayerInterface_0().getRTSFormInput_0())
            this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
            if ((JR.eq(l_gameCanvas.getGameState_0(), this.f_gameStateFactory.f_PLAYING_GAME_STATE))) {
                l_gameCanvas.updateCurrentTouchInputFactory_1(NoBuildingSelectedTouchButtonsBuilder().jinit_NoBuildingSelectedTouchButtonsBuilder_0())
            } else {
                l_endLevelNoBuildingSelectedTouchButtonsBuilder := EndLevelNoBuildingSelectedTouchButtonsBuilder().jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder_0()
                if ((this.f_touchButtonsBuilderFactory != JNull)) {
                    l_endLevelNoBuildingSelectedTouchButtonsBuilder.add_1(this.f_touchButtonsBuilderFactory.getInstance_0())
                }
                l_gameCanvas.updateCurrentTouchInputFactory_1(l_endLevelNoBuildingSelectedTouchButtonsBuilder)
            }
        }
        this.getSelectedRtsFormInput_0().setSelectedGeographicCellPosition_1(l_geographicMapCellPosition)
        this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(l_rtSLayer)
        this.updatePaintable_0()
    }
    updatePaintable_0() {
        l_list := this.getSelectedBuildingPlayerGameInput_0().getSelectedBasicArrayList_0()
        if ((l_list.size_0() > 1)) {
            l_geographicMapCompositeInterface := this.getGameCanvas_0()
            l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
            this.f_multiSelectPaintable.setBasicColorP_1(l_geographicMapInterface.getForegroundBasicColor_0())
            this.f_multiSelectPaintable.update_1(l_list)
            this.getRTSLayerInfoPaintable_0().updateRTSLayerInfoSelection_1(this.f_multiSelectPaintable)
        } else if ((l_list.size_0() == 1)) {
            l_rtsLayer := l_list.get_1(0)
            this.getRTSLayerInfoPaintable_0().updateRTSLayerInfoSelection_1(l_rtsLayer.createHudPaintable_0())
        } else {
            this.getRTSLayerInfoPaintable_0().updateRTSLayerInfoInit_1(NullInitUpdatePaintable.getInstance_0())
        }
    }
    paint_1(l_graphics) {
        super.paint_1(l_graphics)
        if (((!JR.eq(this.f_startPoint, PointFactory.getInstance_0().f_ZERO_ZERO)) && (!JR.eq(this.f_endPoint, PointFactory.getInstance_0().f_ZERO_ZERO)))) {
            l_graphics.setColor_1(BasicColorFactory.getInstance_0().f_RED.intValue_0())
            l_rectX1 := this.f_startPoint.getX_0()
            l_rectY1 := this.f_startPoint.getY_0()
            l_rectX2 := this.f_endPoint.getX_0()
            l_rectY2 := this.f_endPoint.getY_0()
            if ((l_rectX1 > l_rectX2)) {
                l_rectX2 := l_rectX1
                l_rectX1 := this.f_endPoint.getX_0()
            }
            if ((l_rectY1 > l_rectY2)) {
                l_rectY2 := l_rectY1
                l_rectY1 := this.f_endPoint.getY_0()
            }
            l_graphics.drawRect_4(l_rectX1, l_rectY1, JR.i32(l_rectX2 - l_rectX1), JR.i32(l_rectY2 - l_rectY1))
        }
    }
    onMotionGestureEvent_1(l_motionGestureEvent) {
        this.getMotionGestureInputList_0().add_1(l_motionGestureEvent)
    }
    onScrolledMotionGestureEvent_1(l_motionGestureEvent) {
    }
    getSelectedRtsLayer_0() {
        return this.f_selectedRtsLayer
    }
    setSelectedRtsLayer_1(l_selectedRtsLayer) {
        this.f_selectedRtsLayer := l_selectedRtsLayer
    }
}


