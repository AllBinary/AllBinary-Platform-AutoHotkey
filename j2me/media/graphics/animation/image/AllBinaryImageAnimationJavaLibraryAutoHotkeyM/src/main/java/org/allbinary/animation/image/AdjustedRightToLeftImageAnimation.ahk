; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AdjustedRightToLeftImageAnimation extends RightToLeftImageAnimation {
    f_dx := 0
    f_dy := 0

    initFields_AdjustedRightToLeftImageAnimation() {
    }
    jinit_AdjustedRightToLeftImageAnimation_4(l_image, l_dx, l_dy, l_animationBehavior) {
        this.jinit_RightToLeftImageAnimation_2(l_image, l_animationBehavior)
        this.initFields_AdjustedRightToLeftImageAnimation()
        this.init_2(l_dx, l_dy)
        return this
    }
    init_2(l_dx, l_dy) {
        this.f_dx := l_dx
        this.f_dy := l_dy
    }
    paintXY_3(l_graphics, l_x, l_y) {
        super.paintXY_3(l_graphics, JR.i32(l_x + this.f_dx), JR.i32(l_y + this.f_dy))
    }
}


