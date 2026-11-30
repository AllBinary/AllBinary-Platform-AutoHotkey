; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AdjustedLeftToRightImageAnimation extends LeftToRightImageAnimation {
    f_dx := 0
    f_dy := 0

    initFields_AdjustedLeftToRightImageAnimation() {
    }
    jinit_AdjustedLeftToRightImageAnimation_5(l_image, l_sequenceArray, l_dx, l_dy, l_animationBehavior) {
        this.jinit_LeftToRightImageAnimation_3(l_image, l_sequenceArray, l_animationBehavior)
        this.initFields_AdjustedLeftToRightImageAnimation()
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


