; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture

class TrackballMotionGestureFactory extends JObject {
    f_LEFT := JNull
    f_RIGHT := JNull
    f_UP := JNull
    f_DOWN := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TrackballMotionGestureFactory")
            return
        TrackballMotionGestureFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_TrackballMotionGestureFactory() {
    }
    static getInstance_0() {
        if ((JR.eq(TrackballMotionGestureFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            TrackballMotionGestureFactory.f_instance := TrackballMotionGestureFactory().jinit_TrackballMotionGestureFactory_0()
        }
        return TrackballMotionGestureFactory.f_instance
    }
    jinit_TrackballMotionGestureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TrackballMotionGestureFactory()
        l_MAX := InputFactory.getInstance_0().f_MAX
        this.f_LEFT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 26), "L Trackball")
        this.f_RIGHT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 27), "R Trackball")
        this.f_UP := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 28), "Up Trackball")
        this.f_DOWN := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 29), "D Trackball")
        return this
    }
}


