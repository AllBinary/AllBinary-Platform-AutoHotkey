; Generated Code Do Not Modify
; package org.allbinary.logic.math

class MathUtil extends JObject {
    f_ACCURACY := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MathUtil")
            return
        MathUtil.f_instance := MathUtil().jinit_MathUtil_0()
    }

    initFields_MathUtil() {
        this.f_ACCURACY := 100
    }

    jinit_MathUtil_0() {
        this.jinit_JObject_0()
        this.initFields_MathUtil()
        return this
    }
    static getInstance_0() {
        return MathUtil.f_instance
    }
    getTotalDigits_1(l_digits) {
        l_total := 0
        while ((l_digits > 0)) {
            l_digits := JR.idiv(l_digits, 10)
            l_total++
        }
        return l_total
    }
    sqrt_1(l_value) {
        if ((l_value <= 1)) {
            return l_value
        }
        l_accumulated := (l_value >> ((1) & 31))
        l_result := ((JR.i32(l_accumulated + (JR.idiv(l_value, l_accumulated)))) >> ((1) & 31))
        Loop {
            l_accumulated := l_result
            l_result := ((JR.i32(l_accumulated + (JR.idiv(l_value, l_accumulated)))) >> ((1) & 31))
        } Until !((l_accumulated > l_result))
        return l_accumulated
    }
    sqrtd_1(l_x) {
        if ((l_x == 0)) {
            return Float(JR.f32(0.0))
        }
        if ((l_x < 0)) {
            return Float((-(JR.f32(1.0))))
        }
        l_result := Float(l_x)
        l_index := 0
        jforN66459 := true
        while ((jforN66459 ? (jforN66459 := false, true) : (l_index++, true)) && ((l_index < this.f_ACCURACY))) {
            l_result := JR.fdiv(((l_result + (JR.fdiv(Float(l_x), l_result)))), 2.0)
        }
        return l_result
    }
    abs_1(l_value) {
        return (((l_value < 0)) ? JR.i32(-(l_value)) : l_value)
    }
    abslong_1(l_value) {
        return (((l_value < 0)) ? (-(l_value)) : l_value)
    }
    min_2(l_value, l_value2) {
        return (((l_value <= l_value2)) ? l_value : l_value2)
    }
    max_2(l_value, l_value2) {
        return (((l_value >= l_value2)) ? l_value : l_value2)
    }
}


