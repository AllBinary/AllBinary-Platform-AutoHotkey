; Generated Code Do Not Modify
; package org.allbinary.graphics

class Rectangle extends JObject {
    f_point := JNull
    f_width := 0
    f_height := 0

    initFields_Rectangle() {
    }
    jinit_Rectangle_3(l_point, l_width, l_height) {
        this.jinit_JObject_0()
        this.initFields_Rectangle()
        this.f_point := l_point
        this.f_width := l_width
        this.f_height := l_height
        return this
    }
    getPoint_0() {
        return this.f_point
    }
    setPoint_1(l_point) {
        this.f_point := l_point
    }
    getMaxX_0() {
        return JR.i32(this.f_point.getX_0() + this.f_width)
    }
    getMaxY_0() {
        return JR.i32(this.f_point.getY_0() + this.f_height)
    }
    getWidth_0() {
        return this.f_width
    }
    setWidth_1(l_width) {
        this.f_width := l_width
    }
    getHeight_0() {
        return this.f_height
    }
    setHeight_1(l_height) {
        this.f_height := l_height
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.getPoint_0().toString_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(CommonLabels.getInstance_0().f_WIDTH_LABEL)
        l_stringBuffer.appendint_1(this.getWidth_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(CommonLabels.getInstance_0().f_HEIGHT_LABEL)
        l_stringBuffer.appendint_1(this.getHeight_0())
        l_stringBuffer.append_1(" MaxX: ")
        l_stringBuffer.appendint_1(this.getMaxX_0())
        l_stringBuffer.append_1(" MaxY: ")
        l_stringBuffer.appendint_1(this.getMaxY_0())
        return l_stringBuffer.toString_0()
    }
}


