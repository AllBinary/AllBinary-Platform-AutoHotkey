; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AllBinaryAdjustedAndroidImageRotationAnimation extends AllBinaryFlickerAndroidImageRotationAnimation {
    f_dx := 0
    f_dy := 0

    initFields_AllBinaryAdjustedAndroidImageRotationAnimation() {
    }
    jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior) {
        this.jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior)
        this.initFields_AllBinaryAdjustedAndroidImageRotationAnimation()
        this.init_2(l_dx, l_dy)
        return this
    }
    init_2(l_dx, l_dy) {
        this.f_dx := l_dx
        this.f_dy := l_dy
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
    paintXY_3(l_graphics, l_x, l_y) {
        super.paintXY_3(l_graphics, JR.i32(l_x + this.f_dx), JR.i32(l_y + this.f_dy))
    }
}


