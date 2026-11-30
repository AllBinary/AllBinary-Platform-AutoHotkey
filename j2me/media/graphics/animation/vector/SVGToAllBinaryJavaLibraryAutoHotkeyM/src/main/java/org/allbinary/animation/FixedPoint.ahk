; Generated Code Do Not Modify
; package org.allbinary.animation

class FixedPoint extends JObject {
    f_ONE := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FixedPoint")
            return
        FixedPoint.f_instance := FixedPoint().jinit_FixedPoint_0()
    }

    initFields_FixedPoint() {
        this.f_ONE := JR.i32(1 << ((16) & 31))
    }

    jinit_FixedPoint_0() {
        this.jinit_JObject_0()
        this.initFields_FixedPoint()
        return this
    }
    static getInstance_0() {
        return FixedPoint.f_instance
    }
    toFixed_1_double(l_val) {
        return JR.d2i(((l_val * 65536.0)))
    }
    toFixed_1_float(l_val) {
        return JR.d2i((JR.f32(l_val * JR.f32(65536.0))))
    }
    mul_2(l_a, l_b) {
        return JR.i32(((((l_a * l_b)) >> ((16) & 63))))
    }
    div_2(l_a, l_b) {
        return JR.i32((JR.ldiv((((l_a) << ((16) & 63))), l_b)))
    }
    toInt_1(l_fixed) {
        return (l_fixed >> ((16) & 31))
    }
    toFixed_1(a1) {
        if (JR.isNum(a1))
            return this.toFixed_1_double(a1)
        if (JR.isNum(a1))
            return this.toFixed_1_float(a1)
        return this.toFixed_1_double(a1)
    }
}


