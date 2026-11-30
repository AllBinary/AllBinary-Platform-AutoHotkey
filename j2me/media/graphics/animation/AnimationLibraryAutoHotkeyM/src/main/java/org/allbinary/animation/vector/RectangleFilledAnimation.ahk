; Generated Code Do Not Modify
; package org.allbinary.animation.vector

class RectangleFilledAnimation extends Animation {
    static jinterfaces := " ColorCompositeInterface "
    f_widthP := 0
    f_heightP := 0

    initFields_RectangleFilledAnimation() {
    }
    jinit_RectangleFilledAnimation_3(l_width, l_height, l_basicColor) {
        this.jinit_Animation_0()
        this.initFields_RectangleFilledAnimation()
        this.f_widthP := l_width
        this.f_heightP := l_height
        this.setBasicColorP_1(l_basicColor)
        return this
    }
    nextFrame_0() {
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
        l_graphics.fillRect_4(l_x, l_y, this.f_widthP, this.f_heightP)
    }
    setWidth_1(l_width) {
        this.f_widthP := l_width
    }
    setHeight_1(l_height) {
        this.f_heightP := l_height
    }
    getBasicColorP_0() {
        return super.getBasicColorP_0()
    }
    setBasicColorP_1(l_basicColor) {
        super.setBasicColorP_1(l_basicColor)
    }
}


