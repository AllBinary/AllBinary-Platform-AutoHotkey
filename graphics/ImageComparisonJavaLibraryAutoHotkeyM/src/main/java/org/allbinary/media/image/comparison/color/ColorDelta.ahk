; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.color

class ColorDelta extends JObject {
    static jinterfaces := " CacheableInterface "
    f_rgb1 := 0
    f_rgb2 := 0
    f_key := JNull

    initFields_ColorDelta() {
    }
    jinit_ColorDelta_2(l_rgb1, l_rgb2) {
        this.jinit_JObject_0()
        this.initFields_ColorDelta()
        this.setRgb1_1(l_rgb1)
        this.setRgb2_1(l_rgb2)
        this.f_key := ColorDelta.getKey_2(l_rgb1, l_rgb2)
        return this
    }
    getKey_0() {
        return this.f_key
    }
    static getKey_2(l_rgb1, l_rgb2) {
        return StringMaker().jinit_StringMaker_0().append_1(JInteger.toString_1(l_rgb1)).append_1(CommonSeps.getInstance_0().f_UNDERSCORE).append_1(JInteger.toString_1(l_rgb2)).toString_0()
    }
    getRgb1_0() {
        return this.f_rgb1
    }
    setRgb1_1(l_rgb1) {
        this.f_rgb1 := l_rgb1
    }
    getRgb2_0() {
        return this.f_rgb2
    }
    setRgb2_1(l_rgb2) {
        this.f_rgb2 := l_rgb2
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1("ColorDelta: ").append_1(StringUtil.getInstance_0().toString_1(this.getKey_0())).append_1(" RGB1: ").appendint_1(this.getRgb1_0()).append_1(" RGB2: ").appendint_1(this.getRgb2_0()).toString_0()
    }
}


