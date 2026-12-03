; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class BaseMotionGestureEventListener extends JObject {
    static jinterfaces := " EventListenerInterface "

    jinit_BaseMotionGestureEventListener_0() {
        return this
    }
    onMotionGestureEvent_1(l_motionGestureEvent) {
        throw JR.abstractMethod("onMotionGestureEvent")
    }
    onScrolledMotionGestureEvent_1(l_motionGestureEvent) {
        throw JR.abstractMethod("onScrolledMotionGestureEvent")
    }
}


