; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AdjustedImageArrayRotationAnimation extends ImageArrayRotationAnimation {
    f_dx := 0
    f_dy := 0

    initFields_AdjustedImageArrayRotationAnimation() {
    }
    static createAdjustedImageArrayRotationAnimationInfo_2(l_anyType, l_animationBehavior) {
        l_imageRotationAnimationInfo := l_anyType
        return AdjustedImageArrayRotationAnimation().jinit_AdjustedImageArrayRotationAnimation_6(l_imageRotationAnimationInfo.getImageArray_0(), l_imageRotationAnimationInfo.getAngleInfoP_0(), l_imageRotationAnimationInfo.getTotalAngle_0(), l_imageRotationAnimationInfo.getDx_0(), l_imageRotationAnimationInfo.getDy_0(), l_animationBehavior)
    }
    static createAnimation_4(l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior) {
        return AdjustedImageArrayRotationAnimation().jinit_AdjustedImageArrayRotationAnimation_6(l_imageArray, l_angleInfo, l_totalAngle, JR.i32(-(((l_imageArray[1].getWidth_0() >> ((2) & 31))))), JR.i32(-(((l_imageArray[1].getHeight_0() >> ((2) & 31))))), l_animationBehavior)
    }
    jinit_AdjustedImageArrayRotationAnimation_6(l_imageArray, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior) {
        this.jinit_ImageArrayRotationAnimation_4(l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior)
        this.initFields_AdjustedImageArrayRotationAnimation()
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


