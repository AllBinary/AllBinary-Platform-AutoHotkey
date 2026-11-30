; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameInputMappingCanvas extends GameCommandCanvas {
    static jinterfaces := " InputMappingInterface "
    f_paintable := JNull
    f_helpPaintable := JNull
    f_colorFillPaintable := JNull
    f_inputMapping := JNull
    f_NONE := JNull
    f_abeClientInformation := JNull
    f_selectedGameKey := JNull
    f_selectedInput := JNull
    f_inputFactory := JNull
    static f_NAME := "GameInputMappingCanvas"
    static f_DISPLAY := JNull
    static f_DEFAULT := JNull

    static __New() {
        if (this.Prototype.__Class != "GameInputMappingCanvas")
            return
        GameInputMappingCanvas.f_DISPLAY := Command().jinit_Command_4("Controls", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 2)
        GameInputMappingCanvas.f_DEFAULT := Command().jinit_Command_4("Default", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 2)
    }

    initFields_GameInputMappingCanvas() {
        this.f_NONE := GameKeyFactory.getInstance_0().f_NONE
        this.f_selectedGameKey := this.f_NONE
        this.f_selectedInput := this.f_NONE
        this.f_inputFactory := InputFactory.getInstance_0()
    }
    jinit_GameInputMappingCanvas_4(l_abeClientInformation, l_commandListener, l_allBinaryGameLayerManager, l_helpPaintable) {
        this.jinit_GameCommandCanvas_4(l_commandListener, GameInputMappingCanvas.f_NAME, l_allBinaryGameLayerManager.getBackgroundBasicColor_0(), l_allBinaryGameLayerManager.getForegroundBasicColor_0())
        this.initFields_GameInputMappingCanvas()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        if ((l_helpPaintable == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("Help Paintable Exception"))
        }
        this.f_abeClientInformation := l_abeClientInformation
        this.f_helpPaintable := l_helpPaintable
        this.f_inputMapping := PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0()
        this.f_paintable := ProcessPaintable().jinit_ProcessPaintable_0()
        this.f_colorFillPaintable := ColorFillPaintableFactory.getInstance_0().getInstance_2(l_allBinaryGameLayerManager.getBackgroundBasicColor_0(), false)
        return this
    }
    close_0() {
        super.close_0()
        this.f_paintable.process_0()
        this.f_selectedGameKey := this.f_NONE
        this.f_selectedInput := this.f_NONE
        this.update_0()
    }
    initCommands_1(l_cmdListener) {
        this.removeAllCommands_0()
        this.addCommand_1(GameCommandsFactory.getInstance_0().f_CLOSE_AND_SHOW_GAME_CANVAS)
        this.addCommand_1(GameInputMappingCanvas.f_DEFAULT)
        this.addCommand_1(GameInputMappingInstructionsCanvas.f_DISPLAY)
        this.setCommandListener_1(l_cmdListener)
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
        this.addGameKey_2(l_keyCode, false)
        super.keyPressedByDevice_2(l_keyCode, 0)
    }
    addGameKey_2(l_keyCode, l_repeated) {
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Raw Device Key Code: ").append_1(JInteger.toHexString_1(l_keyCode)).toString_0(), this, this.f_gameInputStrings.f_ADD_KEY_EVENT)
            l_gameKey := this.f_inputToGameKeyMapping.getInstanceForCanvas_2(this, l_keyCode)
            l_input := this.f_inputFactory.getInstanceById_1(l_keyCode)
            this.processInputMapping_2(l_gameKey, l_input)
        } catch Any as jcaughtN85301e {
            jcaughtN85301 := JR.caught(jcaughtN85301e)
            if (JR.instanceOf(jcaughtN85301, "Exception")) {
                l_e := jcaughtN85301
            this.f_logUtil.put_4("Key Event Error", this, this.f_gameInputStrings.f_ADD_KEY_EVENT, l_e)
            } else {
                throw jcaughtN85301
            }
        }
    }
    processInputMapping_2(l_gameKey, l_input) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Start Passed GameKey: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_gameKey))
        l_stringBuffer.append_1(" Input: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(l_input))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_PROCESS)
        if ((!JR.eq(this.f_selectedGameKey, this.f_NONE))) {
            this.gameActionCrud_2(l_gameKey, l_input)
        } else {
            this.setSelectedAction_1(l_gameKey)
        }
    }
    setSelectedAction_1(l_gameKey) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Selected GameKey: ").append_1(this.f_stringUtil.toString_1(l_gameKey)).toString_0(), this, "setSelectedAction")
        this.f_selectedGameKey := l_gameKey
        this.f_selectedInput := this.f_NONE
        this.f_helpPaintable.update_2(this.f_selectedGameKey, this.f_selectedInput)
        this.f_repaintBehavior.onChangeRepaint_1(this)
    }
    gameActionCrud_2(l_gameKey, l_input) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Start GameKey: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(this.f_selectedGameKey))
        l_stringBuffer.append_1(" Input: ")
        l_stringBuffer.append_1(this.f_stringUtil.toString_1(this.f_selectedInput))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "gameActionCrud")
        if ((JR.eq(this.f_selectedInput, this.f_NONE))) {
            l_list := this.f_inputMapping.getInputMapping_0().getMappedInput_1(this.f_selectedGameKey)
            l_isInputAlreadyMappedToSelectedAction := l_list.contains_1(l_input)
            if (l_isInputAlreadyMappedToSelectedAction) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Already Mapped Input: ").append_1(this.f_stringUtil.toString_1(l_input)).toString_0(), this, "gameActionCrud")
                this.f_selectedInput := l_input
                this.f_helpPaintable.update_2(this.f_selectedGameKey, this.f_selectedInput)
                this.f_repaintBehavior.onChangeRepaint_1(this)
            } else {
                this.addNewMapping_2(l_gameKey, l_input)
            }
        } else if (this.f_inputMapping.isDelete_1(l_input)) {
            this.deleteCurrentMapping_0()
        } else {
            this.setSelectedAction_1(l_gameKey)
        }
    }
    addNewMapping_2(l_gameKey, l_input) {
        l_METHOD_NAME := "addNewMapping"
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, l_METHOD_NAME)
        l_isInputAlreadyMapped := this.f_inputMapping.getInputMapping_0().isMapped_1(l_input)
        if (((!l_isInputAlreadyMapped) && (!this.f_inputMapping.isSystemInput_1(l_input)))) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Add Key Mapping : GameKey: ")
            l_stringBuffer.append_1(this.f_stringUtil.toString_1(this.f_selectedGameKey))
            l_stringBuffer.append_1(" Input: ")
            l_stringBuffer.append_1(this.f_stringUtil.toString_1(this.f_selectedInput))
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_METHOD_NAME)
            this.f_inputMapping.getInputMapping_0().add_2(this.f_selectedGameKey, l_input)
            this.f_selectedInput := l_input
            this.update_0()
        } else {
            this.f_logUtil.putF_3("Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", this, l_METHOD_NAME)
            this.setSelectedAction_1(l_gameKey)
        }
    }
    deleteCurrentMapping_0() {
        l_METHOD_NAME := "deleteCurrentMapping"
        l_list := this.f_inputMapping.getInputMapping_0().getMappedInput_1(this.f_selectedGameKey)
        if ((l_list.size_0() > 1)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Start GameKey: ")
            l_stringBuffer.append_1("Remove Key Mapping: GameKey: ")
            l_stringBuffer.append_1(this.f_stringUtil.toString_1(this.f_selectedGameKey))
            l_stringBuffer.append_1(" Input: ")
            l_stringBuffer.append_1(this.f_stringUtil.toString_1(this.f_selectedInput))
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_METHOD_NAME)
            this.f_inputMapping.getInputMapping_0().remove_2(this.f_selectedGameKey, this.f_selectedInput)
            this.f_selectedInput := this.f_NONE
            this.update_0()
        } else {
            this.f_logUtil.putF_3("Can't Remove Last Key Mapping", this, l_METHOD_NAME)
        }
    }
    setDefault_0() {
        this.f_inputMapping.setDefault_1(this.f_abeClientInformation)
        this.f_helpPaintable.update_2(this.f_NONE, this.f_NONE)
        this.f_repaintBehavior.onChangeRepaint_1(this)
    }
    update_0() {
        this.f_inputMapping.update_1(this.f_abeClientInformation)
        this.f_helpPaintable.update_2(this.f_selectedGameKey, this.f_selectedInput)
        this.f_repaintBehavior.onChangeRepaint_1(this)
    }
    paint_1(l_graphics) {
        this.f_colorFillPaintable.paint_1(l_graphics)
        this.f_helpPaintable.paint_1(l_graphics)
        this.f_paintable.paint_1(l_graphics)
        super.paint_1(l_graphics)
    }
}


