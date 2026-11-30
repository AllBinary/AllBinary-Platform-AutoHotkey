; Generated Code Do Not Modify
; package org.allbinary.graphics

class GPoint extends JObject {
    f_x := 0
    f_y := 0
    f_z := 0
    static f_POINT_LABEL := "Point: "

    initFields_GPoint() {
    }
    static getInstance_1(l_point) {
        return GPoint().jinit_GPoint_3(l_point.getX_0(), l_point.getY_0(), l_point.getZ_0())
    }
    jinit_GPoint_3(l_x, l_y, l_z) {
        this.jinit_JObject_0()
        this.initFields_GPoint()
        this.f_x := l_x
        this.f_y := l_y
        this.f_z := l_z
        return this
    }
    getX_0() {
        return this.f_x
    }
    getY_0() {
        return this.f_y
    }
    getZ_0() {
        return this.f_z
    }
    getRawX_0() {
        return this.f_x
    }
    getRawY_0() {
        return this.f_y
    }
    getRawZ_0() {
        return this.f_z
    }
    toString_0() {
        return GPoint.toStringStatic_3(this.getX_0(), this.getY_0(), this.getZ_0())
    }
    static toStringStatic_3(l_x, l_y, l_z) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_positionStrings := PositionStrings.getInstance_0()
        l_stringBuffer.append_1(GPoint.f_POINT_LABEL)
        l_stringBuffer.append_1(l_positionStrings.f_X_LABEL)
        l_stringBuffer.appendint_1(l_x)
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_Y_LABEL)
        l_stringBuffer.appendint_1(l_y)
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_Z_LABEL)
        l_stringBuffer.appendint_1(l_z)
        return l_stringBuffer.toString_0()
    }
}


