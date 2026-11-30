; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class BasicMotionGesturesHandler extends BasicEventHandler {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicMotionGesturesHandler")
            return
        BasicMotionGesturesHandler.f_SINGLETON := BasicMotionGesturesHandler().jinit_BasicMotionGesturesHandler_0()
    }

    initFields_BasicMotionGesturesHandler() {
    }
    static getInstance_0() {
        return BasicMotionGesturesHandler.f_SINGLETON
    }
    jinit_BasicMotionGesturesHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_BasicMotionGesturesHandler()
        return this
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_baseMotionGestureEventListener := l_eventListenerInterface
        l_baseMotionGestureEventListener.onMotionGestureEvent_1(l_eventObject)
    }
}


