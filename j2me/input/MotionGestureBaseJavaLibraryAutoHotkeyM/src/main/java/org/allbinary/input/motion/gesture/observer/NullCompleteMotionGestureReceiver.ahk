; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class NullCompleteMotionGestureReceiver extends JObject {
    static jinterfaces := " CompleteMotionGestureListenerInterface "
    f_logUtil := JNull

    initFields_NullCompleteMotionGestureReceiver() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NullCompleteMotionGestureReceiver_0() {
        this.jinit_JObject_0()
        this.initFields_NullCompleteMotionGestureReceiver()
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3("Null Gesture Reciever", this, l_commonStrings.f_CONSTRUCTOR)
        return this
    }
    onMotionGestureCompleted_1(l_list) {
    }
}


