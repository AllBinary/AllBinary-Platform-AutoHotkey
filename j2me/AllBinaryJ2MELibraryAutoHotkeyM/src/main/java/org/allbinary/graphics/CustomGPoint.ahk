; Generated Code Do Not Modify
; package org.allbinary.graphics

class CustomGPoint extends GPoint {
    f_cx := 0
    f_cy := 0
    f_cz := 0
    static f_NULL_CUSTOM_POINT := JNull

    static __New() {
        if (this.Prototype.__Class != "CustomGPoint")
            return
        CustomGPoint.f_NULL_CUSTOM_POINT := CustomGPoint().jinit_CustomGPoint_3(0, 0, 0)
    }

    initFields_CustomGPoint() {
    }
    static getInstance_1(l_point) {
        return CustomGPoint().jinit_CustomGPoint_3(l_point.getX_0(), l_point.getY_0(), l_point.getZ_0())
    }
    static getInstance3_2(l_x, l_y) {
        return CustomGPoint().jinit_CustomGPoint_3(l_x, l_y, 3)
    }
    jinit_CustomGPoint_3(l_x, l_y, l_z) {
        this.jinit_GPoint_3(l_x, l_y, l_z)
        this.initFields_CustomGPoint()
        return this
    }
    setX_1(l_x) {
        this.f_cx := l_x
    }
    getX_0() {
        return this.f_cx
    }
    setY_1(l_y) {
        this.f_cy := l_y
    }
    getY_0() {
        return this.f_cy
    }
    setZ_1(l_z) {
        this.f_cz := l_z
    }
    getZ_0() {
        return this.f_cz
    }
}


