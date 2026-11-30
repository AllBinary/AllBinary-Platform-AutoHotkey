; Generated Code Do Not Modify
; package org.allbinary.input.gyro

class OrientationMotionGestureFactory extends JObject {
    f_LEFT := JNull
    f_RIGHT := JNull
    f_UP := JNull
    f_DOWN := JNull
    f_ROLL_LEFT := JNull
    f_ROLL_RIGHT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OrientationMotionGestureFactory")
            return
        OrientationMotionGestureFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_OrientationMotionGestureFactory() {
    }
    static getInstance_0() {
        if ((JR.eq(OrientationMotionGestureFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            OrientationMotionGestureFactory.f_instance := OrientationMotionGestureFactory().jinit_OrientationMotionGestureFactory_0()
        }
        return OrientationMotionGestureFactory.f_instance
    }
    jinit_OrientationMotionGestureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OrientationMotionGestureFactory()
        l_MAX := InputFactory.getInstance_0().f_MAX
        this.f_LEFT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 20), "Left Orient")
        this.f_RIGHT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 21), "Right Orient")
        this.f_UP := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 22), "Up Orient")
        this.f_DOWN := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 23), "Down Orient")
        this.f_ROLL_LEFT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 24), "Roll Left")
        this.f_ROLL_RIGHT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 25), "Roll Right")
        return this
    }
}


