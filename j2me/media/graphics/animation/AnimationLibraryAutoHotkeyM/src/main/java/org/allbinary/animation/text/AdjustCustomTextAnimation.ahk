; Generated Code Do Not Modify
; package org.allbinary.animation.text

class AdjustCustomTextAnimation extends CustomTextAnimation {
    f_dx := 0
    f_dy := 0

    initFields_AdjustCustomTextAnimation() {
    }
    jinit_AdjustCustomTextAnimation_5(l_text, l_fontSize, l_dx, l_dy, l_animationBehavior) {
        this.jinit_CustomTextAnimation_3(l_text, l_fontSize, l_animationBehavior)
        this.initFields_AdjustCustomTextAnimation()
        this.f_dx := l_dx
        this.f_dy := l_dy
        return this
    }
    getDx_0() {
        return this.f_dx
    }
    setDx_1(l_dx) {
        this.f_dx := l_dx
    }
    getDy_0() {
        return this.f_dy
    }
    setDy_1(l_dy) {
        this.f_dy := l_dy
    }
    paintXY_3(l_graphics, l_x, l_y) {
        super.paintXY_3(l_graphics, JR.i32(l_x + this.f_dx), JR.i32(l_y + this.f_dy))
    }
}


