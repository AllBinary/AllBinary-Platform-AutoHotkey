; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AdjustedImageArrayAnimation extends ImageArrayAnimation {
    f_dx := 0
    f_dy := 0

    initFields_AdjustedImageArrayAnimation() {
    }
    jinit_AdjustedImageArrayAnimation_4(l_imageArray, l_dx, l_dy, l_animationBehavior) {
        this.jinit_ImageArrayAnimation_2(l_imageArray, l_animationBehavior)
        this.initFields_AdjustedImageArrayAnimation()
        this.init_2(l_dx, l_dy)
        return this
    }
    init_2(l_dx, l_dy) {
        this.setDx_1(l_dx)
        this.setDy_1(l_dy)
    }
    paintXY_3(l_graphics, l_x, l_y) {
        super.paintXY_3(l_graphics, JR.i32(l_x + this.f_dx), JR.i32(l_y + this.f_dy))
    }
    setDx_1(l_dx) {
        this.f_dx := l_dx
    }
    getDx_0() {
        return this.f_dx
    }
    setDy_1(l_dy) {
        this.f_dy := l_dy
    }
    getDy_0() {
        return this.f_dy
    }
}


