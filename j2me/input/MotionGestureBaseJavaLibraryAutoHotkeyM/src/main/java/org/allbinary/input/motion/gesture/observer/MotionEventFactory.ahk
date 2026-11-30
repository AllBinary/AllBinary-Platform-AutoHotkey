; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class MotionEventFactory extends JObject {
    static jinterfaces := " AllBinaryEventObjectFactoryInterface "
    f_source := JNull
    f_id := 0
    static f_index := 0

    initFields_MotionEventFactory() {
    }
    jinit_MotionEventFactory_2(l_source, l_id) {
        this.jinit_JObject_0()
        this.initFields_MotionEventFactory()
        this.f_source := l_source
        this.f_id := l_id
        MotionEventFactory.f_index := TouchMotionGestureFactory.getInstance_0().f_LAST_MOTION.getId_0()
        return this
    }
    getInstance_0() {
        l_inputFactory := InputFactory.getInstance_0()
        l_input := l_inputFactory.getInstanceById_1((MotionEventFactory.f_index++))
        if ((JR.eq(l_input, l_inputFactory.f_NO_INPUT))) {
            return MotionGestureEvent().jinit_MotionGestureEvent_3(this.f_source, this.f_id, TouchMotionGestureFactory.getInstance_0().f_NO_MOTION)
        } else {
            return MotionGestureEvent().jinit_MotionGestureEvent_3(this.f_source, this.f_id, l_input)
        }
    }
}


