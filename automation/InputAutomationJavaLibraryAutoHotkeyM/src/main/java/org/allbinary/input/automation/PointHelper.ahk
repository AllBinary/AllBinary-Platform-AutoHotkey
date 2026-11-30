; Generated Code Do Not Modify
; package org.allbinary.input.automation

class PointHelper extends JObject {
    static f_two := 2

    initFields_PointHelper() {
    }
    jinit_PointHelper_0() {
        this.jinit_JObject_0()
        this.initFields_PointHelper()
        return this
    }
    static getCenterPoint_1(l_rectangle) {
        l_x := (Float(l_rectangle.getX_0()) + JR.fdiv(Float(l_rectangle.getWidth_0()), PointHelper.f_two))
        l_y := (Float(l_rectangle.getY_0()) + JR.fdiv(Float(l_rectangle.getHeight_0()), PointHelper.f_two))
        return PointFactory.getInstance_2(JR.d2i(l_x), JR.d2i(l_y))
    }
}


