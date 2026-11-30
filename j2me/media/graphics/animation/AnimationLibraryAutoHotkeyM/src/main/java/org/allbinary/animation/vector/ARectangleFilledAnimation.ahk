; Generated Code Do Not Modify
; package org.allbinary.animation.vector

class ARectangleFilledAnimation extends RectangleFilledAnimation {
    f_x := 0
    f_y := 0

    initFields_ARectangleFilledAnimation() {
    }
    jinit_ARectangleFilledAnimation_0() {
        this.jinit_RectangleFilledAnimation_3(0, 0, BasicColorFactory.getInstance_0().f_BLACK)
        this.initFields_ARectangleFilledAnimation()
        return this
    }
    nextFrame_0() {
    }
    paintXY_3(l_graphics, l_unusedX, l_unusedY) {
        super.paintXY_3(l_graphics, this.f_x, this.f_y)
    }
}


