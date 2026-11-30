; Generated Code Do Not Modify
; package org.allbinary.game.input.motion.action

class SingleKeyPressGameKeyFromMotionGestureEventListener extends CompleteMotionGestureInputEventListener {
    f_logUtil := JNull

    initFields_SingleKeyPressGameKeyFromMotionGestureEventListener() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0() {
        this.jinit_CompleteMotionGestureInputEventListener_0()
        this.initFields_SingleKeyPressGameKeyFromMotionGestureEventListener()
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onCompleteMotionGestureInputEvent_1(l_completeMotionGestureInputEvent) {
        try {
            l_gameKeyCompleteMotionGestureInputEvent := l_completeMotionGestureInputEvent
            l_gameKeyEvent := l_gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent_0()
            PressGameKeyEventHandler.getInstance_0().fireEvent_1(l_gameKeyEvent)
        } catch Any as jcaughtN68852e {
            jcaughtN68852 := JR.caught(jcaughtN68852e)
            if (JR.instanceOf(jcaughtN68852, "Exception")) {
                l_e := jcaughtN68852
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "onCompleteMotionGestureInputEvent", l_e)
            } else {
                throw jcaughtN68852
            }
        }
    }
}


