; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class BasicColor extends JObject {
    f_name := JNull
    f_value := 0
    f_redComponent := 0.0
    f_greenComponent := 0.0
    f_blueComponent := 0.0
    f_alphaComponent := 0.0
    f_red := 0
    f_green := 0
    f_blue := 0
    f_alpha := 0

    initFields_BasicColor() {
    }
    jinit_BasicColor_3(l_alphaValue, l_value, l_name) {
        this.jinit_JObject_0()
        this.initFields_BasicColor()
        this.f_name := l_name
        l_tempValue := 0
        l_basicColorUtil := BasicColorUtil.getInstance_0()
        if (l_basicColorUtil.f_isAlpha) {
            if (l_basicColorUtil.f_ffOpaque) {
                l_tempValue := (l_alphaValue | l_value)
            } else {
                l_tempValue := (0x00000000 | l_value)
            }
        } else {
            l_tempValue := l_value
        }
        l_alphaInt := ((((l_tempValue >> ((24) & 31))) & 255))
        this.f_alpha := JR.i16(l_alphaInt)
        this.f_alphaComponent := JR.f32(JR.fdiv((JR.f32(l_alphaInt)), 255.0))
        l_redInt := ((((l_tempValue >> ((16) & 31))) & 255))
        this.f_red := JR.i16(l_redInt)
        this.f_redComponent := JR.f32(JR.fdiv((JR.f32(l_redInt)), 255.0))
        l_greenInt := ((((l_tempValue >> ((8) & 31))) & 255))
        this.f_green := JR.i16(l_greenInt)
        this.f_greenComponent := JR.f32(JR.fdiv((JR.f32(l_greenInt)), 255.0))
        l_blueInt := (((l_tempValue) & 255))
        this.f_blue := JR.i16(l_blueInt)
        this.f_blueComponent := JR.f32(JR.fdiv((JR.f32(l_blueInt)), 255.0))
        this.f_value := l_tempValue
        return this
    }
    intValue_0() {
        return this.f_value
    }
    toInt_0() {
        return this.f_value
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("BasicColor: ")
        l_stringBuffer.append_1("Alpha: ")
        l_stringBuffer.appendshort_1(this.f_alpha)
        l_stringBuffer.append_1(" Red: ")
        l_stringBuffer.appendshort_1(this.f_red)
        l_stringBuffer.append_1(" Green: ")
        l_stringBuffer.appendshort_1(this.f_green)
        l_stringBuffer.append_1(" Blue: ")
        l_stringBuffer.appendshort_1(this.f_blue)
        l_stringBuffer.append_1(" Value: ")
        l_stringBuffer.appendint_1(this.f_value)
        return l_stringBuffer.toString_0()
    }
    getName_0() {
        return this.f_name
    }
    getRedComponent_0() {
        return this.f_redComponent
    }
    getGreenComponent_0() {
        return this.f_greenComponent
    }
    getBlueComponent_0() {
        return this.f_blueComponent
    }
    getAlphaComponent_0() {
        return this.f_alphaComponent
    }
}


