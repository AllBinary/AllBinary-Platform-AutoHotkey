; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class MovedMotionGesturesHandler extends BasicEventHandler {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "MovedMotionGesturesHandler")
            return
        MovedMotionGesturesHandler.f_SINGLETON := MovedMotionGesturesHandler().jinit_MovedMotionGesturesHandler_0()
    }

    initFields_MovedMotionGesturesHandler() {
    }
    static getInstance_0() {
        return MovedMotionGesturesHandler.f_SINGLETON
    }
    jinit_MovedMotionGesturesHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_MovedMotionGesturesHandler()
        return this
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_baseMotionGestureEventListener := l_eventListenerInterface
        l_baseMotionGestureEventListener.onMotionGestureEvent_1(l_eventObject)
    }
}


