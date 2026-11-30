; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable

class ScreenRelationalUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ScreenRelationalUtil")
            return
        ScreenRelationalUtil.f_instance := ScreenRelationalUtil().jinit_ScreenRelationalUtil_0()
    }

    initFields_ScreenRelationalUtil() {
    }

    jinit_ScreenRelationalUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ScreenRelationalUtil()
        return this
    }
    static getInstance_0() {
        return ScreenRelationalUtil.f_instance
    }
    getScaleImage_1(l_image) {
        return this.getScaleWH_2(l_image.getWidth_0(), l_image.getHeight_0())
    }
    getScaleWH_2(l_aWidth, l_aHeight) {
        return this.getScaleWHA_3(l_aWidth, l_aHeight, 20)
    }
    getScaleWHA_3(l_aWidth, l_aHeight, l_add) {
        l_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        l_last := l_displayInfoSingleton.getLast_0()
        l_width := JR.f32(l_last[l_displayInfoSingleton.f_WIDTH + 1])
        l_height := JR.f32(l_last[l_displayInfoSingleton.f_HEIGHT + 1])
        l_largestSize := l_width
        if ((l_largestSize < l_height)) {
            l_largestSize := l_height
        }
        l_scale := JR.f32(JR.fdiv((l_largestSize), JR.f32(l_aWidth)))
        return l_scale
    }
    getScaledHeight_2(l_aWidth, l_aHeight) {
        return JR.d2i((JR.f32(this.getScaleWH_2(l_aWidth, l_aHeight) * JR.f32(l_aHeight))))
    }
    getScaledHeightAdd_3(l_aWidth, l_aHeight, l_add) {
        return JR.d2i((JR.f32(this.getScaleWHA_3(l_aWidth, l_aHeight, l_add) * JR.f32(l_aHeight))))
    }
}


