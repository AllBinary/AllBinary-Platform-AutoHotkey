; Generated Code Do Not Modify
; package org.allbinary.animation.vector

class RectangleAdjustedAnimation extends Animation {
    static jinterfaces := " ColorCompositeInterface "
    f_width := 0
    f_height := 0
    f_offsetX := 0
    f_offsetY := 0

    initFields_RectangleAdjustedAnimation() {
    }
    jinit_RectangleAdjustedAnimation_5(l_width, l_height, l_offsetX, l_offsetY, l_basicColor) {
        this.jinit_Animation_0()
        this.initFields_RectangleAdjustedAnimation()
        this.f_width := l_width
        this.f_height := l_height
        this.f_offsetX := l_offsetX
        this.f_offsetY := l_offsetY
        this.setBasicColorP_1(l_basicColor)
        return this
    }
    nextFrame_0() {
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
        l_graphics.drawRect_4(JR.i32(l_x + this.f_offsetX), JR.i32(l_y + this.f_offsetY), this.f_width, this.f_height)
    }
    setWidth_1(l_width) {
        this.f_width := l_width
    }
    setHeight_1(l_height) {
        this.f_height := l_height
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


