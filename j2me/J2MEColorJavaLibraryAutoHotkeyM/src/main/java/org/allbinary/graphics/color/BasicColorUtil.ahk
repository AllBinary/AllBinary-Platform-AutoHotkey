; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class BasicColorUtil extends JObject {
    f_ZERO_ARRAY := JNull
    f_ALPHA := 0
    f_isAlpha := false
    f_ffOpaque := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicColorUtil")
            return
        BasicColorUtil.f_instance := BasicColorUtil().jinit_BasicColorUtil_0()
    }

    initFields_BasicColorUtil() {
        this.f_ZERO_ARRAY := JR.newArray(0, JNull)
        this.f_ALPHA := JR.i32(0xFF000000)
        this.f_isAlpha := true
        this.f_ffOpaque := true
    }

    jinit_BasicColorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BasicColorUtil()
        return this
    }
    static getInstance_0() {
        return BasicColorUtil.f_instance
    }
    getRGB_3(l_red, l_green, l_blue) {
        l_value := 0
        if (this.f_isAlpha) {
            if (this.f_ffOpaque) {
                l_value := this.f_ALPHA
            }
        }
        l_value := ((JR.i32(l_red << ((16) & 31))) | l_value)
        l_value := ((JR.i32(l_green << ((8) & 31))) | l_value)
        l_value := (l_blue | l_value)
        return l_value
    }
    getARGB_4(l_alphaValue, l_r, l_g, l_b) {
        return JR.i32(JR.i32(JR.i32((((JR.i32(l_alphaValue << ((24) & 31))) & this.f_ALPHA)) + (((JR.i32(l_r << ((16) & 31))) & 0x00FF0000))) + (((JR.i32(l_g << ((8) & 31))) & 0x0000FF00))) + ((l_b & 0x000000FF)))
    }
    get_2(l_alphaValue, l_color) {
        return JR.i32((((JR.i32(l_alphaValue << ((24) & 31))) & this.f_ALPHA)) + l_color)
    }
    invert_1(l_color) {
        return ((JR.i32(0xFFFFFF - l_color)) | this.f_ALPHA)
    }
}


