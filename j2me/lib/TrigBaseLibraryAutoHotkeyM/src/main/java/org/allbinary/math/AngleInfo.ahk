; Generated Code Do Not Modify
; package org.allbinary.math

class AngleInfo extends JObject {
    f_angleIncrementInfo := JNull
    f_angle_0 := 0
    f_frameUtil := JNull
    static f_ANGLE_5 := "Angle: "

    initFields_AngleInfo() {
        this.f_angle_0 := 0
        this.f_frameUtil := FrameUtil.getInstance_0()
    }
    static getInstance_1(l_angleIncrement) {
        return AngleInfo().jinit_AngleInfo_1(AngleIncrementInfoFactory.getInstance_0().getAt_1(l_angleIncrement))
    }
    jinit_AngleInfo_1(l_angleIncrementInfo) {
        this.jinit_JObject_0()
        this.initFields_AngleInfo()
        this.f_angleIncrementInfo := l_angleIncrementInfo
        return this
    }
    adjustAngle_1(l_frame) {
        l_newAngle := JR.i32(JR.i32(this.f_angleIncrementInfo.getAngleIncrement_0() * l_frame) - 90)
        this.setAngle_1(JR.i16(this.f_frameUtil.adjustAngleToFrameAngle_1(l_newAngle)))
    }
    getAngle_0() {
        return this.f_angle_0
    }
    setAngle_1(l_angle) {
        this.f_angle_0 := l_angle
    }
    getAngleIncrementInfo_0() {
        return this.f_angleIncrementInfo
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(AngleInfo.f_ANGLE_5)
        l_stringBuffer.appendshort_1(this.f_angle_0)
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(this.getAngleIncrementInfo_0()))
        return l_stringBuffer.toString_0()
    }
}


