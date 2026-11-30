; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison.pixel

class PixelDelta extends JObject {
    static jinterfaces := " CacheableInterface "
    f_point := JNull
    f_colorDelta := JNull
    f_key := JNull

    initFields_PixelDelta() {
    }
    jinit_PixelDelta_2(l_point, l_colorDelta) {
        this.jinit_JObject_0()
        this.initFields_PixelDelta()
        this.setPoint_1(l_point)
        this.setColorDelta_1(l_colorDelta)
        this.f_key := PixelDelta.getKey_2(this.getPoint_0(), this.getColorDelta_0())
        return this
    }
    getKey_0() {
        return this.f_key
    }
    static getKey_2(l_point, l_colorDelta) {
        return StringMaker().jinit_StringMaker_0().appendint_1(TsUtil.getInstance_0().hashCode_1(l_point)).append_1(CommonSeps.getInstance_0().f_UNDERSCORE).append_1(l_colorDelta.getKey_0().toString_0()).toString_0()
    }
    getPoint_0() {
        return this.f_point
    }
    setPoint_1(l_point) {
        this.f_point := l_point
    }
    getColorDelta_0() {
        return this.f_colorDelta
    }
    setColorDelta_1(l_colorDelta) {
        this.f_colorDelta := l_colorDelta
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1("PixelDelta: Point: ").append_1(this.f_point.toString_0()).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_colorDelta.toString_0()).toString_0()
    }
}


