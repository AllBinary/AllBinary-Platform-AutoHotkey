; Generated Code Do Not Modify
; package org.allbinary.animation

class AdjustedVectorAnimation extends VectorAnimation {
    f_dx := 0
    f_dy := 0

    initFields_AdjustedVectorAnimation() {
    }
    jinit_AdjustedVectorAnimation_5(l_currentPoints, l_basicColor, l_dx, l_dy, l_animationBehavior) {
        this.jinit_VectorAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior)
        this.initFields_AdjustedVectorAnimation()
        this.f_dx := l_dx
        this.f_dy := l_dy
        return this
    }
    paintXY_3(l_graphics, l_x, l_y) {
        super.paintXY_3(l_graphics, JR.i32(l_x + this.f_dx), JR.i32(l_y + this.f_dy))
    }
}


