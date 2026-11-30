; Generated Code Do Not Modify
; package org.allbinary.animation.vector

class CircleAnimation extends Animation {
    static jinterfaces := " ColorCompositeInterface "
    f_TOTAL_ANGLE := 0
    f_width := 0
    f_height := 0

    initFields_CircleAnimation() {
        this.f_TOTAL_ANGLE := JR.d2i(AngleFactory.getInstance_0().f_TOTAL_ANGLE)
    }
    jinit_CircleAnimation_3(l_width, l_height, l_basicColor) {
        this.jinit_Animation_0()
        this.initFields_CircleAnimation()
        this.f_width := l_width
        this.f_height := l_height
        this.setBasicColorP_1(l_basicColor)
        return this
    }
    nextFrame_0() {
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
        l_graphics.drawArc_6(l_x, l_y, this.f_width, this.f_height, 0, this.f_TOTAL_ANGLE)
    }
    getBasicColorP_0() {
        return super.getBasicColorP_0()
    }
    setBasicColorP_1(l_basicColor) {
        super.setBasicColorP_1(l_basicColor)
    }
}


