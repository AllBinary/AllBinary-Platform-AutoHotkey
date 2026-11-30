; Generated Code Do Not Modify
; package org.allbinary.game.input.motion.action

class GameKeyFromMotionGestureEventListener extends CompleteMotionGestureInputEventListener {
    f_logUtil := JNull
    f_previousGameKeyEvent := JNull

    initFields_GameKeyFromMotionGestureEventListener() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_previousGameKeyEvent := GameKeyEvent.f_NONE
    }

    jinit_GameKeyFromMotionGestureEventListener_0() {
        this.jinit_CompleteMotionGestureInputEventListener_0()
        this.initFields_GameKeyFromMotionGestureEventListener()
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onCompleteMotionGestureInputEvent_1(l_completeMotionGestureInputEvent) {
        try {
            l_gameKeyCompleteMotionGestureInputEvent := l_completeMotionGestureInputEvent
            l_gameKeyEvent := l_gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent_0()
            if ((!JR.eq(l_gameKeyEvent, this.f_previousGameKeyEvent))) {
                if ((!JR.eq(this.f_previousGameKeyEvent, GameKeyEvent.f_NONE))) {
                    UpGameKeyEventHandler.getInstance_0().fireEvent_1(this.f_previousGameKeyEvent)
                }
                this.f_previousGameKeyEvent := l_gameKeyEvent
                if (((l_gameKeyEvent != JNull) && (!JR.eq(l_gameKeyEvent, GameKeyEvent.f_NONE)))) {
                    DownGameKeyEventHandler.getInstance_0().fireEvent_1(l_gameKeyEvent)
                }
            }
        } catch Any as jcaughtN69233e {
            jcaughtN69233 := JR.caught(jcaughtN69233e)
            if (JR.instanceOf(jcaughtN69233, "Exception")) {
                l_e := jcaughtN69233
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "onCompleteMotionGestureInputEvent", l_e)
            } else {
                throw jcaughtN69233
            }
        }
    }
}


