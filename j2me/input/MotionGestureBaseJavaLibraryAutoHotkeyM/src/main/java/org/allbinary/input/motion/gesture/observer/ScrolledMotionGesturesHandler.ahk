; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class ScrolledMotionGesturesHandler extends BasicEventHandler {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "ScrolledMotionGesturesHandler")
            return
        ScrolledMotionGesturesHandler.f_SINGLETON := ScrolledMotionGesturesHandler().jinit_ScrolledMotionGesturesHandler_0()
    }

    initFields_ScrolledMotionGesturesHandler() {
    }
    static getInstance_0() {
        return ScrolledMotionGesturesHandler.f_SINGLETON
    }
    jinit_ScrolledMotionGesturesHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_ScrolledMotionGesturesHandler()
        return this
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_baseMotionGestureEventListener := l_eventListenerInterface
        l_baseMotionGestureEventListener.onScrolledMotionGestureEvent_1(l_eventObject)
    }
}


