; Generated Code Do Not Modify
; package org.allbinary.logic.math.vector

class AxisMathVectorUtil extends JObject {
    f_noDecimalTrigTable := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AxisMathVectorUtil")
            return
        AxisMathVectorUtil.f_instance := AxisMathVectorUtil().jinit_AxisMathVectorUtil_0()
    }

    initFields_AxisMathVectorUtil() {
        this.f_noDecimalTrigTable := NoDecimalTrigTable.getInstance_0()
    }

    jinit_AxisMathVectorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AxisMathVectorUtil()
        return this
    }
    static getInstance_0() {
        return AxisMathVectorUtil.f_instance
    }
    calculateX_2(l_magnitude, l_angle) {
        return JR.ldiv((l_magnitude * this.f_noDecimalTrigTable.cos_1(l_angle)), 10)
    }
    calculateY_2(l_magnitude, l_angle) {
        return JR.ldiv((l_magnitude * this.f_noDecimalTrigTable.sin_1(l_angle)), 10)
    }
    calculateZ_2(l_magnitude, l_otherAngle) {
        return JR.ldiv((l_magnitude * this.f_noDecimalTrigTable.sin_1(l_otherAngle)), 10)
    }
}


