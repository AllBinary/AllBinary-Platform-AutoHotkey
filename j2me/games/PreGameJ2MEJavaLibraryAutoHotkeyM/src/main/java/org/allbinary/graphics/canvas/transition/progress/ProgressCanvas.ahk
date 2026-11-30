; Generated Code Do Not Modify
; package org.allbinary.graphics.canvas.transition.progress

class ProgressCanvas extends RunnableCanvas {
    static jinterfaces := " PaintableInterface UpdateMyFontInterface "
    f_hasPainted := false
    f_backgroundBasicColor := JNull
    f_GAUGE_PAINTABLE := JNull
    f_maxValue := 0.0
    f_gauge := JNull
    f_TEXT_4 := JNull
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_allbinaryMidlet := JNull
    f_value := 0.0
    f_text_0 := JNull
    f_background := false
    f_paintable := JNull
    f_inProgress := false
    f_IN_GAME_PROCESSOR := JNull
    f_inGameProcessor := JNull
    f_progressEndListener := JNull
    f_backgroundLabel := JNull
    f_START_BACKGROUND := JNull
    f_ADD_PORTION := JNull
    f_ADD_EARLY_PORTION := JNull

    initFields_ProgressCanvas() {
        this.f_GAUGE_PAINTABLE := ProgressPaintable().jinit_ProgressPaintable_1(this)
        this.f_maxValue := JR.f32(100.0)
        this.f_TEXT_4 := this.f_commonStrings.f_LOADING
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_allbinaryMidlet := AllBinaryMidlet.getNullInstance_0()
        this.f_text_0 := this.f_TEXT_4
        this.f_background := true
        this.f_paintable := this.f_GAUGE_PAINTABLE
        this.f_inProgress := false
        this.f_IN_GAME_PROCESSOR := ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1().jinit_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_0()
        this.f_inGameProcessor := Processor.getInstance_0()
        this.f_progressEndListener := ProgressEndListener.f_instance
        this.f_backgroundLabel := "Background AI Game Loading..."
        this.f_START_BACKGROUND := "startBackground"
        this.f_ADD_PORTION := "addPortion"
        this.f_ADD_EARLY_PORTION := "addEarlyPortion"
    }
    jinit_ProgressCanvas_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_RunnableCanvas_3(NullCommandListener.f_NULL_COMMAND_LISTENER, CanvasStrings.getInstance_0().f_EMPTY_CHILD_NAME_LIST, false)
        this.initFields_ProgressCanvas()
        this.f_backgroundBasicColor := l_backgroundBasicColor
        this.f_gauge := ABCustomGaugeItem().jinit_ABCustomGaugeItem_5(StringUtil.getInstance_0().f_EMPTY_STRING, JR.d2i(this.f_maxValue), 0, l_backgroundBasicColor, l_foregroundBasicColor)
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_gauge.setHeight_1(JR.i32(l_font.getHeight_0() + 2))
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    init_1(l_gameMidlet) {
        this.f_allbinaryMidlet := l_gameMidlet
    }
    update_1(l_graphics) {
    }
    initCommands_1(l_cmdListener) {
    }
    getMaxValue_0() {
        return this.f_maxValue
    }
    start_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_START_METHOD_NAME)
        this.setBackground_1(true)
        this.f_gauge.setHeight_1(30)
        this.f_gauge.setLabel_1(this.f_commonStrings.f_PLEASE_WAIT)
        this.setText_1(this.f_TEXT_4)
        this.setValue_1(0)
        this.f_inGameProcessor := Processor.getInstance_0()
        this.f_paintable := this.f_GAUGE_PAINTABLE
        this.f_inProgress := true
    }
    startBackground_1(l_background) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_START_BACKGROUND)
        this.setBackground_1(l_background)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_gauge.setLabel_1(this.f_backgroundLabel)
        this.setText_1(this.f_TEXT_4)
        this.setValue_1(0)
        this.f_inGameProcessor := Processor.getInstance_0()
        this.f_paintable := this.f_GAUGE_PAINTABLE
    }
    endActual_0() {
        this.f_allbinaryMidlet.commandAction_2(GameCommandsFactory.getInstance_0().f_SHOW_GAME_CANVAS, NullCanvas.f_NULL_CANVAS)
        this.f_inProgress := false
        this.inGame_0()
    }
    inGame_0() {
        this.f_progressEndListener.onEndEvent_0()
        this.f_inGameProcessor := this.f_IN_GAME_PROCESSOR
    }
    end_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_END_METHOD_NAME)
        this.f_gauge.setValue_1(this.getMaxValue_0())
        this.endActual_0()
        this.f_paintable := NullPaintable.getInstance_0()
    }
    endFromInitialLazyLoadingComplete_0() {
        this.f_progressEndListener.onEndEvent_0()
        this.f_gauge.setValue_1(this.getMaxValue_0())
        this.f_inGameProcessor := this.f_IN_GAME_PROCESSOR
    }
    isInGame_0() {
        if ((JR.eq(this.f_inGameProcessor, this.f_IN_GAME_PROCESSOR))) {
            return true
        }
        return false
    }
    endIfPaintedSinceStart_0() {
    }
    addEarlyPortion_3(l_value, l_text, l_index) {
        this.setText_1(StringMaker().jinit_StringMaker_0().append_1(l_text).append_1(SmallIntegerSingletonFactory.getInstance_0().getAt_1(l_index).toString_0()).toString_0())
        this.f_gauge.setValue_1((this.f_gauge.getValue_0() + JR.f32(JR.fdiv(this.getMaxValue_0(), JR.f32(l_value)))))
    }
    addPortion_3(l_value, l_text, l_index) {
        this.setText_1(StringMaker().jinit_StringMaker_0().append_1(l_text).append_1(SmallIntegerSingletonFactory.getInstance_0().getAt_1(l_index).toString_0()).toString_0())
        PreLogUtil.put_3(this.f_text_0, this, this.f_ADD_PORTION)
        this.f_gauge.setValue_1((this.f_gauge.getValue_0() + JR.f32(JR.fdiv(this.getMaxValue_0(), JR.f32(l_value)))))
    }
    addNormalPortion_2(l_value, l_text) {
        if ((!JR.eq(this.f_text_0, l_text))) {
            PreLogUtil.put_3(l_text, this, this.f_ADD_PORTION)
        }
        this.setText_1(l_text)
        this.f_gauge.setValue_1((this.f_gauge.getValue_0() + JR.f32(JR.fdiv(this.getMaxValue_0(), JR.f32(l_value)))))
    }
    setValue_1(l_value) {
        this.f_value := JR.f32(l_value)
        this.f_gauge.setValue_1(JR.f32(l_value))
    }
    paint_1(l_graphics) {
        this.f_paintable.paint_1(l_graphics)
    }
    paint2_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_graphics.setColor_1(this.f_backgroundBasicColor.intValue_0())
        l_graphics.fillRect_4(0, 0, this.f_displayInfo.getLastWidth_0(), this.f_displayInfo.getLastHeight_0())
        this.f_gauge.paintXY_3(l_graphics, 0, 0)
        this.f_hasPainted := true
    }
    paintThreed_1(l_graphics) {
    }
    getValue_0() {
        return this.f_value
    }
    setText_1(l_text) {
        this.f_text_0 := l_text
    }
    getText_0() {
        return this.f_text_0
    }
    setBackground_1(l_background) {
        this.f_background := l_background
    }
    isBackground_0() {
        return this.f_background
    }
}

class ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 extends Processor {
    f_pathFindingThreadPool := JNull

    initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1() {
    }
        jinit_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_0() {
            this.jinit_Processor_0()
            this.initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1()
            this.f_pathFindingThreadPool := PathFindingThreadPool.getInstance_0()
            return this
        }
        process_0() {
            this.f_pathFindingThreadPool.runAPriorityTask_0()
        }
}


