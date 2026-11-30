; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class BasicColorFactory extends JObject {
    f_NULL_COLOR := JNull
    f_TAN := JNull
    f_SKIN_PINK := JNull
    f_RED := JNull
    f_LIGHT_RED := JNull
    f_DARK_GREEN := JNull
    f_GREEN := JNull
    f_LIGHT_GREEN := JNull
    f_PURPLE := JNull
    f_BLUE := JNull
    f_LIGHT_BLUE := JNull
    f_VERY_LIGHT_BLUE := JNull
    f_PUCE := JNull
    f_AQUA := JNull
    f_YELLOW := JNull
    f_PINK := JNull
    f_BLACK := JNull
    f_GREY := JNull
    f_LIGHT_GREY := JNull
    f_DARK_GREY := JNull
    f_ORANGE := JNull
    f_BROWN := JNull
    f_WHITE := JNull
    f_TRANSPARENT_COLOR := JNull
    f_TRANSPARENT_GREY := JNull
    f_TRANSPARENT_BLACK := JNull
    f_TRANSPARENT_RED := JNull
    f_CLEAR_COLOR := JNull
    f_BORDER_COLOR := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicColorFactory")
            return
        BasicColorFactory.f_instance := BasicColorFactory().jinit_BasicColorFactory_0()
    }

    initFields_BasicColorFactory() {
        this.f_NULL_COLOR := this.createInstanceARGB_5(255, 255, 255, 255, "null color")
        this.f_TAN := this.createInstance_1(0xE9D8B5)
        this.f_SKIN_PINK := this.createInstance_1(0xFDCECE)
        this.f_RED := this.createInstanceAN_3(BasicColorUtil.getInstance_0().f_ALPHA, 0xFF0000, "red")
        this.f_LIGHT_RED := this.createInstanceAN_3(BasicColorUtil.getInstance_0().f_ALPHA, 0xFFA0A0, "light red")
        this.f_DARK_GREEN := this.createInstance_1(0x00FF00)
        this.f_GREEN := this.createInstanceAN_3(BasicColorUtil.getInstance_0().f_ALPHA, 0x00DD00, "green")
        this.f_LIGHT_GREEN := this.createInstance_1(0x007700)
        this.f_PURPLE := this.createInstanceAN_3(BasicColorUtil.getInstance_0().f_ALPHA, 0x400040, "purple")
        this.f_BLUE := this.createInstanceAN_3(BasicColorUtil.getInstance_0().f_ALPHA, 0x0000FF, "blue")
        this.f_LIGHT_BLUE := this.createInstance_1(0x00aaff)
        this.f_VERY_LIGHT_BLUE := this.createInstance_1(0x000033)
        this.f_PUCE := this.createInstance_1(0xFF00AA)
        this.f_AQUA := this.createInstance_1(0x00FFFF)
        this.f_YELLOW := this.createInstanceAN_3(BasicColorUtil.getInstance_0().f_ALPHA, 0xFFFF00, "yellow")
        this.f_PINK := this.createInstance_1(0xFF00FF)
        this.f_BLACK := this.createInstanceAN_3(BasicColorUtil.getInstance_0().f_ALPHA, 0x000000, "black")
        this.f_GREY := this.createInstanceAN_3(BasicColorUtil.getInstance_0().f_ALPHA, 0xAAAAAA, "grey")
        this.f_LIGHT_GREY := this.createInstance_1(0xC0C0C0)
        this.f_DARK_GREY := this.createInstance_1(0x404040)
        this.f_ORANGE := this.createInstance_1(0xe07718)
        this.f_BROWN := this.createInstance_1(0x956B00)
        this.f_WHITE := this.createInstance_1(0xFFFFFF)
        this.f_TRANSPARENT_COLOR := this.createInstanceAN_3(0x00000000, 0x000000, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_TRANSPARENT_GREY := this.createInstanceAN_3(0x52000000, 0xECECEC, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_TRANSPARENT_BLACK := this.createInstanceAN_3(0x52000000, 0x000000, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_TRANSPARENT_RED := this.createInstanceAN_3(0x52000000, 0xFF0000, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_CLEAR_COLOR := this.f_BLACK
        this.f_BORDER_COLOR := this.f_WHITE
    }

    jinit_BasicColorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicColorFactory()
        return this
    }
    static getInstance_0() {
        return BasicColorFactory.f_instance
    }
    createInstance_1(l_value) {
        return BasicColor().jinit_BasicColor_3(BasicColorUtil.getInstance_0().f_ALPHA, l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    createInstanceA_2(l_alphaValue, l_value) {
        return BasicColor().jinit_BasicColor_3(l_alphaValue, l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    createInstanceAN_3(l_alphaValue, l_value, l_name) {
        return BasicColor().jinit_BasicColor_3(l_alphaValue, l_value, l_name)
    }
    createInstanceARGB_5(l_alphaValue, l_r, l_g, l_b, l_name) {
        l_ALPHA_MASK := JR.i32(0xFF000000)
        return BasicColor().jinit_BasicColor_3(l_alphaValue, JR.i32(JR.i32(JR.i32((((JR.i32(l_alphaValue << ((24) & 31))) & l_ALPHA_MASK)) + (((JR.i32(l_r << ((16) & 31))) & 0x00FF0000))) + (((JR.i32(l_g << ((8) & 31))) & 0x0000FF00))) + ((l_b & 0x000000FF))), StringUtil.getInstance_0().f_EMPTY_STRING)
    }
}


