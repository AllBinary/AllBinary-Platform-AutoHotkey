; Generated Code Do Not Modify
; package org.allbinary.game.input

class CompleteMotionGestureInputEvent extends AllBinaryEventObject {
    static jinterfaces := " CompleteMotionGestureInputInterface "
    f_logUtil := JNull
    f_name := JNull
    f_motionGestureInput := JNull

    initFields_CompleteMotionGestureInputEvent() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_motionGestureInput := TouchMotionGestureFactory.getInstance_0().f_NO_MOTION
    }
    jinit_CompleteMotionGestureInputEvent_2(l_name, l_motionGestureInput) {
        this.jinit_AllBinaryEventObject_1(l_motionGestureInput)
        this.initFields_CompleteMotionGestureInputEvent()
        this.setName_1(l_name)
        try {
            this.setMotionGestureInput_1(l_motionGestureInput)
        } catch Any as jcaughtN67969e {
            jcaughtN67969 := JR.caught(jcaughtN67969e)
            if (JR.instanceOf(jcaughtN67969, "Exception")) {
                l_e := jcaughtN67969
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "InputToGameKeyEventAction", l_e)
            } else {
                throw jcaughtN67969
            }
        }
        return this
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    getName_0() {
        return this.f_name
    }
    setMotionGestureInput_1(l_motionGestureInput) {
        this.f_motionGestureInput := l_motionGestureInput
    }
    getMotionGestureInput_0() {
        return this.f_motionGestureInput
    }
}


