; Generated Code Do Not Modify
; package org.allbinary.math

class AngleFactory extends JObject {
    f_logUtil := JNull
    f_TOTAL_ANGLE := 0
    f_QUARTER_TOTAL_ANGLE := 0
    f_angleArray := JNull
    f_NEGATIVE_ONE := 0
    f_NOT_ANGLE := JNull
    f_DOWN := JNull
    f_UP := JNull
    f_LEFT := JNull
    f_RIGHT := JNull
    f_frameUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AngleFactory")
            return
        AngleFactory.f_instance := AngleFactory().jinit_AngleFactory_0()
    }

    initFields_AngleFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_TOTAL_ANGLE := 360
        this.f_QUARTER_TOTAL_ANGLE := 90
        this.f_angleArray := JR.newArray(this.f_TOTAL_ANGLE, JNull)
        this.f_NEGATIVE_ONE := JR.i16(JR.i32(-(1)))
        this.f_NOT_ANGLE := NamedAngle().jinit_NamedAngle_2(this.f_NEGATIVE_ONE, CommonStrings.getInstance_0().f_EMPTY)
        this.f_frameUtil := FrameUtil.getInstance_0()
    }
    static getInstance_0() {
        return AngleFactory.f_instance
    }
    jinit_AngleFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AngleFactory()
        l_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
        l_total := JR.i16(this.f_angleArray.Length)
        this.f_UP := NamedAngle().jinit_NamedAngle_2(JR.i16(0), l_commonPhoneStrings.f_UP)
        this.f_angleArray[1] := this.f_UP
        l_index := 1
        jforN68548 := true
        while ((jforN68548 ? (jforN68548 := false, true) : (l_index++, true)) && ((l_index < 90))) {
            this.f_angleArray[l_index + 1] := Angle().jinit_Angle_1(JR.i16(l_index))
        }
        this.f_RIGHT := NamedAngle().jinit_NamedAngle_2(JR.i16(90), l_commonPhoneStrings.f_RIGHT)
        this.f_angleArray[91] := this.f_RIGHT
        l_index := 91
        jforN68783 := true
        while ((jforN68783 ? (jforN68783 := false, true) : (l_index++, true)) && ((l_index < 180))) {
            this.f_angleArray[l_index + 1] := Angle().jinit_Angle_1(JR.i16(l_index))
        }
        this.f_DOWN := NamedAngle().jinit_NamedAngle_2(JR.i16(180), l_commonPhoneStrings.f_DOWN)
        this.f_angleArray[181] := this.f_DOWN
        l_index := 181
        jforN69018 := true
        while ((jforN69018 ? (jforN69018 := false, true) : (l_index++, true)) && ((l_index < 270))) {
            this.f_angleArray[l_index + 1] := Angle().jinit_Angle_1(JR.i16(l_index))
        }
        this.f_LEFT := NamedAngle().jinit_NamedAngle_2(JR.i16(270), l_commonPhoneStrings.f_LEFT)
        this.f_angleArray[271] := this.f_LEFT
        l_index := 271
        jforN69253 := true
        while ((jforN69253 ? (jforN69253 := false, true) : (l_index++, true)) && ((l_index < l_total))) {
            this.f_angleArray[l_index + 1] := Angle().jinit_Angle_1(JR.i16(l_index))
        }
        return this
    }
    getAt_1(l_index) {
        l_adjustedIndex := this.f_frameUtil.adjustAngleToFrameAngle_1(l_index)
        return this.f_angleArray[l_adjustedIndex + 1]
    }
    getClosestDirection_1(l_angle) {
        if (((((l_angle >= 315) && (l_angle < 360))) || (((l_angle >= 0) && (l_angle < 45))))) {
            return this.f_UP
        } else if (((l_angle >= 45) && (l_angle < 135))) {
            return this.f_RIGHT
        } else if (((l_angle >= 135) && (l_angle < 225))) {
            return this.f_DOWN
        } else if (((l_angle >= 225) && (l_angle < 315))) {
            return this.f_LEFT
        }
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getGeneralDirection_0() {
        return this.f_NOT_ANGLE
    }
    static main_1(l_args) {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_angleFactory := AngleFactory.getInstance_0()
        l_index := 0
        jforN70173 := true
        while ((jforN70173 ? (jforN70173 := false, true) : (l_index++, true)) && ((l_index < 360))) {
            l_stringMaker.appendint_1(l_index).append_1(CommonSeps.getInstance_0().f_FORWARD_SLASH).appendshort_1(l_angleFactory.getClosestDirection_1(l_index).getValue_0()).append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        }
        LogUtil.getInstance_0().putF_3(l_stringMaker.toString_0(), "main", "main")
    }
}


