; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class FormInputProcessor extends InputProcessor {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_gameKeyEventFactory := JNull
    f_downKeyEventHandler := JNull
    f_upGameKeyEventHandler := JNull
    f_inputFactory := JNull
    f_platformKeyFactory := JNull
    f_allBinaryGameCanvas := JNull

    initFields_FormInputProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
        this.f_downKeyEventHandler := DownKeyEventHandler.getInstance_0()
        this.f_upGameKeyEventHandler := UpGameKeyEventHandler.getInstance_0()
        this.f_inputFactory := InputFactory.getInstance_0()
        this.f_platformKeyFactory := PlatformKeyFactory.getInstance_0()
    }
    jinit_FormInputProcessor_1(l_allBinaryGameCanvas) {
        this.jinit_InputProcessor_0()
        this.initFields_FormInputProcessor()
        this.f_allBinaryGameCanvas := l_allBinaryGameCanvas
        return this
    }
    keyPressedByDevice_2(l_keyCode, l_deviceId) {
        try {
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_inputFactory.f_KEY_CODE_LABEL).appendint_1(l_keyCode).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_inputFactory.f_DEVICE_ID_LABEL).appendint_1(l_deviceId).toString_0(), this, this.f_gameInputStrings.f_KEY_PRESSED)
            l_input := this.f_inputFactory.getInstanceById_1(l_keyCode)
            l_gameKeyEvent := this.f_gameKeyEventFactory.getInstanceForInput_2(this.f_allBinaryGameCanvas, l_input)
            this.f_downKeyEventHandler.fireEventForGameKeyEvent_1(l_gameKeyEvent)
        } catch Any as jcaughtN83896e {
            jcaughtN83896 := JR.caught(jcaughtN83896e)
            if (JR.instanceOf(jcaughtN83896, "Exception")) {
                l_e := jcaughtN83896
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_ADD_KEY_EVENT, l_e)
            } else {
                throw jcaughtN83896
            }
        }
    }
    keyReleasedByDevice_3(l_canvas, l_keyCode, l_deviceId) {
        try {
            l_input := this.f_inputFactory.getInstanceById_1(l_keyCode)
            if (this.f_platformKeyFactory.isEnter_1(l_input)) {
                PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_inputFactory.f_KEY_CODE_LABEL).appendint_1(l_keyCode).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_inputFactory.f_DEVICE_ID_LABEL).appendint_1(l_deviceId).toString_0(), this, this.f_gameInputStrings.f_KEY_RELEASED)
                l_gameKey := GameKeyFactory.getInstance_0().f_KEY_NUM0
                l_gameKeyEventSourceInterface := l_canvas
                l_gameKeyEvent := this.f_gameKeyEventFactory.getInstanceForInput_2(l_gameKeyEventSourceInterface, l_gameKey)
                this.f_upGameKeyEventHandler.fireEvent_1(l_gameKeyEvent)
                this.f_upGameKeyEventHandler.getInstanceForDevice_1(l_deviceId).fireEvent_1(l_gameKeyEvent)
            }
        } catch Any as jcaughtN84464e {
            jcaughtN84464 := JR.caught(jcaughtN84464e)
            if (JR.instanceOf(jcaughtN84464, "Exception")) {
                l_e := jcaughtN84464
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_ADD_KEY_EVENT, l_e)
            } else {
                throw jcaughtN84464
            }
        }
    }
}


