; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.observer

class MotionEventCircularPool extends JObject {
    f_MIN := 0
    f_eventPool := JNull

    initFields_MotionEventCircularPool() {
        this.f_MIN := TouchMotionGestureFactory.getInstance_0().f_LAST_MOTION.getId_0()
        this.f_eventPool := AllBinaryEventCircularPool().jinit_AllBinaryEventCircularPool_1(JR.i32((JR.i32(InputFactory.getInstance_0().f_MAX - 1)) - this.f_MIN))
    }
    static createPool_1(l_id) {
        return MotionEventCircularPool().jinit_MotionEventCircularPool_1(l_id)
    }
    jinit_MotionEventCircularPool_1(l_id) {
        this.jinit_JObject_0()
        this.initFields_MotionEventCircularPool()
        this.f_eventPool.initAllBinaryEventCircularPool_1(MotionEventFactory().jinit_MotionEventFactory_2(this.f_eventPool, l_id))
        return this
    }
    getInstance_1(l_motionGestureInput) {
        return this.f_eventPool.getInstance_1(JR.i32(l_motionGestureInput.getId_0() - this.f_MIN))
    }
}


