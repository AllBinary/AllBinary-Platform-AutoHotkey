; Generated Code Do Not Modify
; package org.allbinary.math

class DistanceUtil extends JObject {
    f_mathUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DistanceUtil")
            return
        DistanceUtil.f_instance := DistanceUtil().jinit_DistanceUtil_0()
    }

    initFields_DistanceUtil() {
        this.f_mathUtil := MathUtil.getInstance_0()
    }

    jinit_DistanceUtil_0() {
        this.jinit_JObject_0()
        this.initFields_DistanceUtil()
        return this
    }
    static getInstance_0() {
        return DistanceUtil.f_instance
    }
    getDistance_4(l_x1, l_y1, l_x2, l_y2) {
        l_dx := JR.i32(l_x1 - l_x2)
        l_dy := JR.i32(l_y1 - l_y2)
        return this.f_mathUtil.sqrt_1(JR.i32((JR.i32(l_dx * l_dx)) + (JR.i32(l_dy * l_dy))))
    }
}


