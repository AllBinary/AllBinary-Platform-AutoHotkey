; Generated Code Do Not Modify
; package org.allbinary.animation

class PGUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PGUtil")
            return
        PGUtil.f_instance := PGUtil().jinit_PGUtil_0()
    }

    initFields_PGUtil() {
    }

    jinit_PGUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PGUtil()
        return this
    }
    static getInstance_0() {
        return PGUtil.f_instance
    }
    flattenCubicBezier_12(l_x0, l_y0, l_x1, l_y1, l_x2, l_y2, l_x3, l_y3, l_outX, l_outY, l_count, l_maxPoints) {
        l_fixedPoint := FixedPoint.getInstance_0()
        l_steps := 10
        l_i := 1
        jforN65853 := true
        while ((jforN65853 ? (jforN65853 := false, true) : (l_i++, true)) && ((l_i <= l_steps))) {
            l_t := l_fixedPoint.div_2(l_fixedPoint.toFixed_1(Float(l_i)), l_fixedPoint.toFixed_1(l_steps))
            l_mt := JR.i32(l_fixedPoint.f_ONE - l_t)
            l_mt3 := l_fixedPoint.mul_2(l_fixedPoint.mul_2(l_mt, l_mt), l_mt)
            l_mt2t3 := JR.i32(3 * l_fixedPoint.mul_2(l_fixedPoint.mul_2(l_mt, l_mt), l_t))
            l_mtt23 := JR.i32(3 * l_fixedPoint.mul_2(l_fixedPoint.mul_2(l_mt, l_t), l_t))
            l_t3 := l_fixedPoint.mul_2(l_fixedPoint.mul_2(l_t, l_t), l_t)
            l_x := JR.i32(JR.i32(JR.i32(l_fixedPoint.mul_2(l_mt3, l_x0) + l_fixedPoint.mul_2(l_mt2t3, l_x1)) + l_fixedPoint.mul_2(l_mtt23, l_x2)) + l_fixedPoint.mul_2(l_t3, l_x3))
            l_y := JR.i32(JR.i32(JR.i32(l_fixedPoint.mul_2(l_mt3, l_y0) + l_fixedPoint.mul_2(l_mt2t3, l_y1)) + l_fixedPoint.mul_2(l_mtt23, l_y2)) + l_fixedPoint.mul_2(l_t3, l_y3))
            if ((l_count[1] < l_maxPoints)) {
                l_outX[l_count[1] + 1] := l_x
                l_outY[l_count[1] + 1] := l_y
                l_count[1]++
            }
        }
    }
}


