; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameCommandCanvas extends MyCanvas {
    static jinterfaces := " MenuListener DisplayChangeEventListener UpdateMyFontInterface "
    f_repaintProcessor := JNull
    f_gameInputStrings := JNull
    f_foregroundBasicColor := JNull
    f_backgroundBasicColor := JNull
    f_inputToGameKeyMapping := JNull
    f_gameKeyFactory := JNull
    f_gameKeyEventFactory := JNull
    f_downGameKeyEventHandler := JNull
    f_upGameKeyEventHandler := JNull
    f_repaintBehavior := JNull
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_foregroundColor := 0
    f_backgroundColor := 0
    f_menuInputProcessor := JNull
    f_menuPaintable := JNull
    f_menuForm := JNull
    f_isSingleKeyRepeatableProcessing := false
    f_fontHeight := 0
    static f_id := 0

    initFields_GameCommandCanvas() {
        this.f_repaintProcessor := ScreenRepaintProcessorFactory.getInstance_0().create_1(this)
        this.f_gameInputStrings := GameInputStrings.getInstance_0()
        this.f_inputToGameKeyMapping := PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0()
        this.f_gameKeyFactory := GameKeyFactory.getInstance_0()
        this.f_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
        this.f_downGameKeyEventHandler := DownGameKeyEventHandler.getInstance_0()
        this.f_upGameKeyEventHandler := UpGameKeyEventHandler.getInstance_0()
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_menuInputProcessor := NoMenuInputProcessor.getInstance_0()
        this.f_menuPaintable := NullPaintable.getInstance_0()
        this.f_menuForm := PaintableForm.getNullPaintableForm_0()
        this.f_isSingleKeyRepeatableProcessing := Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().f_SINGLE_KEY_REPEAT_PRESS)
        this.f_fontHeight := 0
    }
    jinit_GameCommandCanvas_4(l_cmdListener, l_name, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_MyCanvas_2(l_name, CanvasStrings.getInstance_0().f_EMPTY_CHILD_NAME_LIST)
        this.initFields_GameCommandCanvas()
        this.f_repaintBehavior := RepaintBehavior.getInstance_0()
        this.f_foregroundBasicColor := l_foregroundBasicColor
        this.f_backgroundBasicColor := l_backgroundBasicColor
        this.f_foregroundColor := this.f_foregroundBasicColor.intValue_0()
        this.f_backgroundColor := this.f_backgroundBasicColor.intValue_0()
        this.initCommands_1(l_cmdListener)
        if ((!JR.eq(l_cmdListener, NullCommandListener.f_NULL_COMMAND_LISTENER))) {
            try {
                this.initMenu_0()
                this.f_repaintProcessor.process_0()
            } catch Any as jcaughtN86715e {
                jcaughtN86715 := JR.caught(jcaughtN86715e)
                if (JR.instanceOf(jcaughtN86715, "Exception")) {
                    l_e := jcaughtN86715
                throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
                } else {
                    throw jcaughtN86715
                }
            }
        }
        return this
    }
    updateMeasurement_1(l_graphics) {
        try {
            l_font := l_graphics.getFont_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_START).append_1(this.f_canvasStrings.f_FD_WIDTH).appendint_1(MyFontProcessor.defaultCharWidth_1(l_font)).append_1(this.f_canvasStrings.f_FD_HEIGHT).appendint_1(l_font.getHeight_0()).toString_0(), this, this.f_canvasStrings.f_UPDATE_MEASUREMENT)
            this.f_fontHeight := l_font.getHeight_0()
            l_rectangle := this.createRectangle_1(this.f_menuForm.size_0())
            this.f_menuForm.init_2(l_rectangle, FormTypeFactory.getInstance_0().f_VERTICAL_CENTER_FORM)
            this.update_0()
        } catch Any as jcaughtN86936e {
            jcaughtN86936 := JR.caught(jcaughtN86936e)
            if (JR.instanceOf(jcaughtN86936, "Exception")) {
                l_e := jcaughtN86936
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_canvasStrings.f_ON_DISPLAY_CHANGE_EVENT, l_e)
            } else {
                throw jcaughtN86936
            }
        }
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onDisplayChangeEvent_1(l_displayChangeEvent) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_START).append_1(DisplayInfoSingleton.getInstance_0().toString_0()).toString_0(), this, this.f_canvasStrings.f_ON_DISPLAY_CHANGE_EVENT)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    initCommands_1(l_cmdListener) {
        this.removeAllCommands_0()
        this.addCommand_1(GameCommandsFactory.getInstance_0().f_CLOSE_AND_SHOW_GAME_CANVAS)
        this.setCommandListener_1(l_cmdListener)
    }
    initMenu_0() {
        l_form := this.createForm_0()
        this.f_menuForm := l_form
        if ((!JR.eq(l_form, ScrollSelectionFormNoneFactory.getInstance_0()))) {
            this.setMenuInputProcessor_1(ImmediateCommandFormInputProcessor().jinit_ImmediateCommandFormInputProcessor_4(BasicArrayListD().jinit_BasicArrayListD_0(), JR.i32(-(1)), this, l_form))
            this.f_menuPaintable := FormPaintable().jinit_FormPaintable_1(l_form)
        }
        this.f_repaintBehavior.onChangeRepaint_1(this)
    }
    createForm_0() {
        l_items := CommandTextItemArrayFactory().jinit_CommandTextItemArrayFactory_1(AllCommandsVisitor().jinit_AllCommandsVisitor_0()).getInstance_3(this.getCommandStack_0(), this.f_backgroundBasicColor, this.f_foregroundBasicColor)
        l_rectangle := this.createRectangle_1(l_items.Length)
        return CommandCurrentSelectionFormFactory.getInstance_8(StringUtil.getInstance_0().f_EMPTY_STRING, l_items, l_rectangle, FormTypeFactory.getInstance_0().f_VERTICAL_CENTER_FORM, 15, false, this.f_backgroundBasicColor, this.f_foregroundBasicColor)
    }
    createRectangle_1(l_size) {
        l_height := JR.i32(l_size * this.f_fontHeight)
        l_startY := JR.i32((JR.idiv(JR.i32(this.f_displayInfo.getLastHeight_0() * 2), 3)) - l_height)
        l_pointFactory := PointFactory.getInstance_0()
        l_rectangle := Rectangle().jinit_Rectangle_3(l_pointFactory.createXY_2(30, l_startY), JR.i32(this.f_displayInfo.getLastWidth_0() - 30), l_startY)
        return l_rectangle
    }
    open_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "open")
        BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(this.getMenuInputProcessor_0())
        GameKeyEventHandler.getInstance_0().addListener_1(this.getMenuInputProcessor_0())
        DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(this)
    }
    close_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CLOSE)
        BasicMotionGesturesHandler.getInstance_0().removeListener_1(this.getMenuInputProcessor_0())
        GameKeyEventHandler.getInstance_0().removeListener_1(this.getMenuInputProcessor_0())
        DisplayChangeEventHandler.getInstance_0().removeListener_1(this)
    }
    update_0() {
        this.f_repaintProcessor.process_0()
    }
    getSourceId_0() {
        return GameCommandCanvas.f_id
    }
    keyPressed_1(l_keyCode) {
        this.keyPressedByDevice_2(l_keyCode, 0)
    }
    keyReleased_1(l_keyCode) {
        this.keyReleasedByDevice_2(l_keyCode, 0)
    }
    keyRepeated_1(l_keyCode) {
        this.keyRepeatedByDevice_2(l_keyCode, 0)
    }
    keyPressedByDevice_2(l_keyCode, l_deviceId) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().f_SPACE).appendint_1(l_keyCode).toString_0(), this, this.f_gameInputStrings.f_KEY_PRESSED)
        this.addGameKeyEvent_3(l_keyCode, 0, false)
    }
    keyReleasedByDevice_2(l_keyCode, l_deviceId) {
        this.removeGameKeyEvent_3(l_keyCode, l_deviceId, false)
    }
    keyRepeatedByDevice_2(l_keyCode, l_deviceId) {
        if (this.f_isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent_3(l_keyCode, l_deviceId, true)
        }
    }
    addGameKeyEvent_3(l_keyCode, l_deviceId, l_repeated) {
        try {
            l_gameKey := this.f_inputToGameKeyMapping.getInstanceForCanvas_2(this, l_keyCode)
            if ((!JR.eq(l_gameKey, this.f_gameKeyFactory.f_NONE))) {
                l_gameKeyEvent := this.f_gameKeyEventFactory.getInstanceForInput_2(this, l_gameKey)
                this.f_downGameKeyEventHandler.fireEvent_1(l_gameKeyEvent)
                this.f_downGameKeyEventHandler.getInstanceForDevice_1(l_deviceId).fireEvent_1(l_gameKeyEvent)
            } else {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameInputStrings.f_NO_KEY).appendint_1(l_keyCode).toString_0(), this, this.f_gameInputStrings.f_ADD_KEY_EVENT)
            }
        } catch Any as jcaughtN90420e {
            jcaughtN90420 := JR.caught(jcaughtN90420e)
            if (JR.instanceOf(jcaughtN90420, "Exception")) {
                l_e := jcaughtN90420
            this.f_logUtil.put_4("Key Event Error", this, this.f_gameInputStrings.f_ADD_KEY_EVENT, l_e)
            } else {
                throw jcaughtN90420
            }
        }
    }
    removeGameKeyEvent_3(l_keyCode, l_deviceId, l_repeated) {
        try {
            l_gameKey := this.f_inputToGameKeyMapping.getInstanceForCanvas_2(this, l_keyCode)
            if ((!JR.eq(l_gameKey, this.f_gameKeyFactory.f_NONE))) {
                l_gameKeyEvent := this.f_gameKeyEventFactory.getInstanceForInput_2(this, l_gameKey)
                this.f_upGameKeyEventHandler.fireEvent_1(l_gameKeyEvent)
                this.f_upGameKeyEventHandler.getInstanceForDevice_1(l_deviceId).fireEvent_1(l_gameKeyEvent)
            } else {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameInputStrings.f_NO_KEY).appendint_1(l_keyCode).toString_0(), this, this.f_gameInputStrings.f_REMOVE_KEY_EVENT)
            }
        } catch Any as jcaughtN91011e {
            jcaughtN91011 := JR.caught(jcaughtN91011e)
            if (JR.instanceOf(jcaughtN91011, "Exception")) {
                l_e := jcaughtN91011
            this.f_logUtil.put_4("Key Event Error", this, this.f_gameInputStrings.f_REMOVE_KEY_EVENT, l_e)
            } else {
                throw jcaughtN91011
            }
        }
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        this.f_menuPaintable.paint_1(l_graphics)
        this.f_repaintBehavior.repaint_1(this)
    }
    setMenuInputProcessor_1(l_menuInputProcessor) {
        this.f_menuInputProcessor := l_menuInputProcessor
    }
    getMenuInputProcessor_0() {
        return this.f_menuInputProcessor
    }
}


