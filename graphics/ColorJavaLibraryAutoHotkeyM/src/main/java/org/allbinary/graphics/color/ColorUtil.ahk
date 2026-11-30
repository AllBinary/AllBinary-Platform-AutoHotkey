; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class ColorUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ColorUtil")
            return
        ColorUtil.f_instance := ColorUtil().jinit_ColorUtil_0()
    }

    initFields_ColorUtil() {
    }

    jinit_ColorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ColorUtil()
        return this
    }
    static getInstance_0() {
        return ColorUtil.f_instance
    }
    isGreyishOrWhiteLike_1(l_color) {
        if ((((Math.abs_1(JR.i32(l_color.getRed_0() - l_color.getGreen_0())) > 20) || (Math.abs_1(JR.i32(l_color.getRed_0() - l_color.getBlue_0())) > 20)) || (Math.abs_1(JR.i32(l_color.getGreen_0() - l_color.getBlue_0())) > 20))) {
            return false
        }
        return true
    }
    isDark_1(l_color) {
        if ((((l_color.getRed_0() < 0x77) && (l_color.getRed_0() < 0x77)) && (l_color.getRed_0() < 0x77))) {
            return true
        }
        return false
    }
}


