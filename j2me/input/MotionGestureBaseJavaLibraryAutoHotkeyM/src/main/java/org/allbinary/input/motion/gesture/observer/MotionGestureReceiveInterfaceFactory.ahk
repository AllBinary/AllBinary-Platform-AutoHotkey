; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class MotionGestureReceiveInterfaceFactory extends JObject {

    initFields_MotionGestureReceiveInterfaceFactory() {
    }

    jinit_MotionGestureReceiveInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_MotionGestureReceiveInterfaceFactory()
        return this
    }
    static getInstance_0() {
        l_configuration := MotionGestureConfigurationFactory.getInstance_0()
        if ((!l_configuration.isExecutingActionsAllowed_0())) {
            return NullCompleteMotionGestureReceiver().jinit_NullCompleteMotionGestureReceiver_0()
        } else {
            return ResolveCompleteMotionGestureListener().jinit_ResolveCompleteMotionGestureListener_0()
        }
    }
}


