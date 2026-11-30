; Generated Code Do Not Modify
; package org.allbinary.android.input.motion

class BaseGameInputMotionEventProcessor extends MotionEventProcessor {
    f_commonStrings := JNull
    f_gameMotionGestureListener := JNull

    initFields_BaseGameInputMotionEventProcessor() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_BaseGameInputMotionEventProcessor_0() {
        this.jinit_MotionEventProcessor_0()
        this.initFields_BaseGameInputMotionEventProcessor()
        this.f_gameMotionGestureListener := GameMotionGestureListener().jinit_GameMotionGestureListener_1(MotionGestureReceiveInterfaceFactory.getInstance_0())
        this.addListener_0()
        return this
    }
    process_1(l_motionEvent) {
    }
    addListener_0() {
        l_motionGesturesHandler := BasicMotionGesturesHandler.getInstance_0()
        l_motionGesturesHandler.addListenerInterface_1(this.f_gameMotionGestureListener)
    }
}


