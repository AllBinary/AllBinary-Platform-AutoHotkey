; Generated Code Do Not Modify
; package org.allbinary.game.input.motion.action

class NoCompleteMotionGestureInputEventListener extends JObject {
    static jinterfaces := " CompleteMotionGestureInputEventListenerInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NoCompleteMotionGestureInputEventListener")
            return
        NoCompleteMotionGestureInputEventListener.f_instance := NoCompleteMotionGestureInputEventListener().jinit_NoCompleteMotionGestureInputEventListener_0()
    }

    initFields_NoCompleteMotionGestureInputEventListener() {
    }
    jinit_NoCompleteMotionGestureInputEventListener_0() {
        this.jinit_JObject_0()
        this.initFields_NoCompleteMotionGestureInputEventListener()
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onCompleteMotionGestureInputEvent_1(l_completeMotionGestureInputEvent) {
    }
    static getInstance_0() {
        return NoCompleteMotionGestureInputEventListener.f_instance
    }
}


