; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AdjustedImageBaseRotationAnimation extends ImageBaseRotationAnimation {
    f_dx := 0
    f_dy := 0

    initFields_AdjustedImageBaseRotationAnimation() {
    }
    jinit_AdjustedImageBaseRotationAnimation_6(l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior) {
        this.jinit_ImageBaseRotationAnimation_4(l_image, l_angleInfo, l_totalAngle, l_animationBehavior)
        this.initFields_AdjustedImageBaseRotationAnimation()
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


