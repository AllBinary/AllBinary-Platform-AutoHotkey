; Generated Code Do Not Modify
; package org.allbinary.animation.vector

class RectangleFilledAdjustedAnimation extends RectangleFilledAnimation {
    static jinterfaces := " ColorCompositeInterface "
    f_offsetX := 0
    f_offsetY := 0

    initFields_RectangleFilledAdjustedAnimation() {
    }
    jinit_RectangleFilledAdjustedAnimation_5(l_width, l_height, l_offsetX, l_offsetY, l_basicColor) {
        this.jinit_RectangleFilledAnimation_3(l_width, l_height, l_basicColor)
        this.initFields_RectangleFilledAdjustedAnimation()
        this.f_offsetX := l_offsetX
        this.f_offsetY := l_offsetY
        this.setBasicColorP_1(l_basicColor)
        return this
    }
    nextFrame_0() {
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
        super.paintXY_3(l_graphics, JR.i32(l_x + this.f_offsetX), JR.i32(l_y + this.f_offsetY))
    }
    setOffsetX_1(l_offsetX) {
        this.f_offsetX := l_offsetX
    }
    setOffsetY_1(l_offsetY) {
        this.f_offsetY := l_offsetY
    }
    getBasicColorP_0() {
        return super.getBasicColorP_0()
    }
    setBasicColorP_1(l_basicColor) {
        super.setBasicColorP_1(l_basicColor)
    }
}


