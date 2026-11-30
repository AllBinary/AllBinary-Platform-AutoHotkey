; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonInput extends Input {
    static jinterfaces := " GameKeyEventSourceInterface "
    f_logUtil := JNull
    f_gameKeyEventFactory := JNull
    f_TOUCH_BUTTON_SOURCE_ID := 0
    f_gameKeyEvent := JNull

    initFields_TouchButtonInput() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
        this.f_TOUCH_BUTTON_SOURCE_ID := this.f_gameKeyEventFactory.f_TOUCH_BUTTON_SOURCE_ID
        this.f_gameKeyEvent := GameKeyEvent.f_NONE
    }
    jinit_TouchButtonInput_2(l_id, l_name) {
        this.jinit_Input_2(l_id, l_name)
        this.initFields_TouchButtonInput()
        l_inputFactory := InputFactory.getInstance_0()
        l_inputFactory.add_2(this.getId_0(), this)
        return this
    }
    update_1(l_inputToGameKeyMapping) {
        try {
            l_gameKey := l_inputToGameKeyMapping.getInstance_1(this.getId_0())
            this.f_gameKeyEvent := this.f_gameKeyEventFactory.getInstanceForInput_2(this, l_gameKey)
        } catch Any as jcaughtN69211e {
            jcaughtN69211 := JR.caught(jcaughtN69211e)
            if (JR.instanceOf(jcaughtN69211, "Exception")) {
                l_e := jcaughtN69211
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_UPDATE, l_e)
            } else {
                throw jcaughtN69211
            }
        }
    }
    getSourceId_0() {
        return this.f_TOUCH_BUTTON_SOURCE_ID
    }
    getGameKeyEvent_0() {
        return this.f_gameKeyEvent
    }
}


