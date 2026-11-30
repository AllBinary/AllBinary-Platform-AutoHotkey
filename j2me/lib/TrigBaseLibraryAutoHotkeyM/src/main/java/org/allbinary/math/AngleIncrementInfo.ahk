; Generated Code Do Not Modify
; package org.allbinary.math

class AngleIncrementInfo extends JObject {
    f_angleIncrement := 0
    f_DOWN_FRAME := JNull
    f_UP_FRAME := JNull
    f_LEFT_FRAME := JNull
    f_RIGHT_FRAME := JNull
    f_frameUtil := JNull
    static f_INCREMENT := "Inc: "

    initFields_AngleIncrementInfo() {
        this.f_frameUtil := FrameUtil.getInstance_0()
    }
    jinit_AngleIncrementInfo_1(l_angleIncrement) {
        this.jinit_JObject_0()
        this.initFields_AngleIncrementInfo()
        this.f_angleIncrement := l_angleIncrement
        l_angleFactory := AngleFactory.getInstance_0()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        this.f_DOWN_FRAME := l_smallIntegerSingletonFactory.getAt_1(JR.idiv(l_angleFactory.f_DOWN.getValue_0(), this.f_angleIncrement))
        this.f_UP_FRAME := l_smallIntegerSingletonFactory.getAt_1(l_angleFactory.f_UP.getValue_0())
        this.f_LEFT_FRAME := l_smallIntegerSingletonFactory.getAt_1(JR.idiv(l_angleFactory.f_LEFT.getValue_0(), this.f_angleIncrement))
        this.f_RIGHT_FRAME := l_smallIntegerSingletonFactory.getAt_1(JR.idiv(l_angleFactory.f_RIGHT.getValue_0(), this.f_angleIncrement))
        return this
    }
    getFrameAngle_1(l_frame) {
        return this.f_frameUtil.getFrameAngle_2(l_frame, this.f_angleIncrement)
    }
    getAngleIncrement_0() {
        return this.f_angleIncrement
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(AngleIncrementInfo.f_INCREMENT).appendshort_1(this.f_angleIncrement).toString_0()
    }
    getClosestGeneralDirection_1(l_angle) {
        l_closestDirection := SmallIntegerSingletonFactory.getInstance_0().getAt_1(360)
        if ((JR.i32(this.f_UP_FRAME.intValue_0() - l_angle) < JR.i32(l_closestDirection.intValue_0() - l_angle))) {
            l_closestDirection := this.f_UP_FRAME
        }
        if ((JR.i32(this.f_DOWN_FRAME.intValue_0() - l_angle) < JR.i32(l_closestDirection.intValue_0() - l_angle))) {
            l_closestDirection := this.f_DOWN_FRAME
        }
        if ((JR.i32(this.f_LEFT_FRAME.intValue_0() - l_angle) < JR.i32(l_closestDirection.intValue_0() - l_angle))) {
            l_closestDirection := this.f_LEFT_FRAME
        }
        if ((JR.i32(this.f_RIGHT_FRAME.intValue_0() - l_angle) < JR.i32(l_closestDirection.intValue_0() - l_angle))) {
            l_closestDirection := this.f_RIGHT_FRAME
        }
        return l_closestDirection.intValue_0()
    }
}


