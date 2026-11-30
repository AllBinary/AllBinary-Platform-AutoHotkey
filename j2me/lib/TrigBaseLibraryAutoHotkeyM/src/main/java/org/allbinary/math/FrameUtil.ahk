; Generated Code Do Not Modify
; package org.allbinary.math

class FrameUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FrameUtil")
            return
        FrameUtil.f_instance := FrameUtil().jinit_FrameUtil_0()
    }

    initFields_FrameUtil() {
    }
    static getInstance_0() {
        return FrameUtil.f_instance
    }
    jinit_FrameUtil_0() {
        this.jinit_JObject_0()
        this.initFields_FrameUtil()
        return this
    }
    getFrameForAngle_2(l_angle, l_angleIncrement) {
        return JR.idiv(this.adjustAngleToFrameAngle_1(l_angle), l_angleIncrement)
    }
    getFrameAngle_2(l_frame, l_angleIncrement) {
        l_frameAngle := JR.i32(JR.i32(l_angleIncrement * l_frame) - 90)
        return this.adjustAngleToFrameAngle_1(l_frameAngle)
    }
    adjustAngleToFrameAngle_1(l_currentAngle) {
        l_angleFactory := AngleFactory.getInstance_0()
        if ((l_currentAngle > 359)) {
            l_currentAngle := (JR.i32(l_currentAngle - l_angleFactory.f_TOTAL_ANGLE))
            while ((l_currentAngle > 359)) {
                l_currentAngle := (JR.i32(l_currentAngle - l_angleFactory.f_TOTAL_ANGLE))
            }
        }
        if ((l_currentAngle < 0)) {
            l_currentAngle := (JR.i32(l_currentAngle + l_angleFactory.f_TOTAL_ANGLE))
            while ((l_currentAngle < 0)) {
                l_currentAngle := (JR.i32(l_currentAngle + l_angleFactory.f_TOTAL_ANGLE))
            }
        }
        return l_currentAngle
    }
}


