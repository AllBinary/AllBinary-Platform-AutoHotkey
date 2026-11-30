; Generated Code Do Not Modify
; package org.allbinary.animation

class FillAnimation extends IndexedAnimation {
    f_pixelBuffer := JNull
    f_width := 0
    f_height := 0

    initFields_FillAnimation() {
    }
    jinit_FillAnimation_4(l_pixelBuffer, l_width, l_height, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_FillAnimation()
        this.f_width := 100
        this.f_height := 100
        this.f_pixelBuffer := l_pixelBuffer
        return this
    }
    setBasicColorP_1(l_basicColor) {
        l_changed := false
        if (((this.getBasicColorP_0() == JNull) || (this.getBasicColorP_0().intValue_0() != l_basicColor.intValue_0()))) {
            l_changed := true
        }
        super.setBasicColorP_1(l_basicColor)
        if (l_changed) {
            this.updateModifiers_0()
        }
    }
    changeBasicColor_1(l_basicColor) {
        l_changed := false
        if (((this.getChangeBasicColor_0() == JNull) || (this.getChangeBasicColor_0().intValue_0() != l_basicColor.intValue_0()))) {
            l_changed := true
        }
        super.changeBasicColor_1(l_basicColor)
        if (l_changed) {
            this.updateModifiers_0()
        }
    }
    setAlpha_1(l_alpha) {
        l_changed := false
        if ((!JR.eq(this.f_alphaP, l_alpha))) {
            l_changed := true
        }
        super.setAlpha_1(l_alpha)
        if (l_changed) {
            this.updateModifiers_0()
        }
    }
    setScale_2(l_scaleX, l_scaleY) {
    }
    setMaxScale_2(l_maxScaleX, l_maxScaleY) {
    }
    updateModifiers_0() {
    }
    paint_1(l_g) {
        l_g.drawRGB_8(this.f_pixelBuffer, 0, this.f_width, 0, 0, this.f_width, this.f_height, true)
    }
}


