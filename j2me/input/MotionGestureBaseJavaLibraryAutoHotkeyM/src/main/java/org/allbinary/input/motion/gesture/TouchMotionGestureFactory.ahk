; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture

class TouchMotionGestureFactory extends JObject {
    f_LEFT := JNull
    f_RIGHT := JNull
    f_UP := JNull
    f_DOWN := JNull
    f_PRESSED := JNull
    f_RELEASED := JNull
    f_DIAGONAL_DOWN_RIGHT := JNull
    f_DIAGONAL_DOWN_LEFT := JNull
    f_DIAGONAL_UP_RIGHT := JNull
    f_DIAGONAL_UP_LEFT := JNull
    f_SCROLL_UP := JNull
    f_SCROLL_DOWN := JNull
    f_NO_MOTION := JNull
    f_LAST_MOTION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchMotionGestureFactory")
            return
        TouchMotionGestureFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_TouchMotionGestureFactory() {
    }
    static getInstance_0() {
        if ((JR.eq(TouchMotionGestureFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            TouchMotionGestureFactory.f_instance := TouchMotionGestureFactory().jinit_TouchMotionGestureFactory_0()
        }
        return TouchMotionGestureFactory.f_instance
    }
    jinit_TouchMotionGestureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TouchMotionGestureFactory()
        l_MAX := InputFactory.getInstance_0().f_MAX
        this.f_LEFT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 3), "Left Touch")
        this.f_RIGHT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 4), "Right Touch")
        this.f_UP := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 5), "Up Touch")
        this.f_DOWN := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 6), "Down Touch")
        this.f_PRESSED := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 7), "Screen Press")
        this.f_RELEASED := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 8), "Released")
        this.f_DIAGONAL_DOWN_RIGHT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 9), "Diagonal Dn R")
        this.f_DIAGONAL_DOWN_LEFT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 10), "Diagonal Dn L")
        this.f_DIAGONAL_UP_RIGHT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 11), "Diagonal Up R")
        this.f_DIAGONAL_UP_LEFT := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 12), "Diagonal Up L")
        this.f_SCROLL_UP := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 13), "Scroll Up")
        this.f_SCROLL_DOWN := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 14), "Scroll Down")
        this.f_NO_MOTION := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 2), "No Motion")
        this.f_LAST_MOTION := MotionGestureInput().jinit_MotionGestureInput_2(JR.i32(l_MAX - 19), "Last Motion")
        return this
    }
}


