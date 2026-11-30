; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameCanvasInputProcessor extends InputProcessor {
    f_logUtil := JNull
    f_allBinaryGameCanvas := JNull
    f_downGameKeyEventHandler := JNull
    f_upGameKeyEventHandler := JNull
    f_downKeyEventHandler := JNull
    f_smallIntegerSingletonFactory := JNull
    f_inputToGameKeyMapping := JNull
    f_NONE := JNull
    f_gameKeyEventFactory := JNull

    initFields_GameCanvasInputProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_downGameKeyEventHandler := DownGameKeyEventHandler.getInstance_0()
        this.f_upGameKeyEventHandler := UpGameKeyEventHandler.getInstance_0()
        this.f_downKeyEventHandler := DownKeyEventHandler.getInstance_0()
        this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        this.f_inputToGameKeyMapping := PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0()
        this.f_NONE := GameKeyFactory.getInstance_0().f_NONE
        this.f_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
    }
    jinit_GameCanvasInputProcessor_1(l_allBinaryGameCanvas) {
        this.jinit_InputProcessor_0()
        this.initFields_GameCanvasInputProcessor()
        this.f_allBinaryGameCanvas := l_allBinaryGameCanvas
        this.f_inputToGameKeyMapping.init_1(this.f_allBinaryGameCanvas)
        return this
    }
    keyPressedByDevice_2(l_keyCode, l_deviceId) {
        try {
            l_gameKey := this.f_inputToGameKeyMapping.getInstanceForCanvas_2(this.f_allBinaryGameCanvas, l_keyCode)
            if ((!JR.eq(l_gameKey, this.f_NONE))) {
                l_gameKeyEvent := this.f_gameKeyEventFactory.getInstanceForInput_2(this.f_allBinaryGameCanvas, l_gameKey)
                this.f_downGameKeyEventHandler.fireEvent_1(l_gameKeyEvent)
                this.f_downGameKeyEventHandler.getInstanceForDevice_1(l_deviceId).fireEvent_1(l_gameKeyEvent)
            } else {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameInputStrings.f_NO_KEY).appendint_1(l_keyCode).toString_0(), this, this.f_gameInputStrings.f_ADD_KEY_EVENT)
            }
            l_keyCodeAsInteger := this.f_smallIntegerSingletonFactory.getAtNoThrow_1(l_keyCode)
            this.f_downKeyEventHandler.fireEventI_1(l_keyCodeAsInteger)
            this.f_downKeyEventHandler.getInstanceForDevice_1(l_deviceId).fireEventI_1(l_keyCodeAsInteger)
        } catch Any as jcaughtN83866e {
            jcaughtN83866 := JR.caught(jcaughtN83866e)
            if (JR.instanceOf(jcaughtN83866, "Exception")) {
                l_e := jcaughtN83866
            this.f_logUtil.put_4("Key Event Error", this, this.f_gameInputStrings.f_ADD_KEY_EVENT, l_e)
            } else {
                throw jcaughtN83866
            }
        }
    }
    keyReleasedByDevice_3(l_canvas, l_keyCode, l_deviceId) {
        this.removeGameKeyEvent_4(l_canvas, l_keyCode, l_deviceId, false)
    }
    removeGameKeyEvent_4(l_canvas, l_keyCode, l_deviceId, l_repeated) {
        try {
            l_gameKey := this.f_inputToGameKeyMapping.getInstanceForCanvas_2(l_canvas, l_keyCode)
            if ((!JR.eq(l_gameKey, this.f_NONE))) {
                l_gameKeyEventSourceInterface := l_canvas
                l_gameKeyEvent := this.f_gameKeyEventFactory.getInstanceForInput_2(l_gameKeyEventSourceInterface, l_gameKey)
                this.f_upGameKeyEventHandler.fireEvent_1(l_gameKeyEvent)
                this.f_upGameKeyEventHandler.getInstanceForDevice_1(l_deviceId).fireEvent_1(l_gameKeyEvent)
            } else {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameInputStrings.f_NO_KEY).appendint_1(l_keyCode).toString_0(), this, this.f_gameInputStrings.f_REMOVE_KEY_EVENT)
            }
        } catch Any as jcaughtN84757e {
            jcaughtN84757 := JR.caught(jcaughtN84757e)
            if (JR.instanceOf(jcaughtN84757, "Exception")) {
                l_e := jcaughtN84757
            this.f_logUtil.put_4("Key Event Error", this, this.f_gameInputStrings.f_REMOVE_KEY_EVENT, l_e)
            } else {
                throw jcaughtN84757
            }
        }
    }
}


