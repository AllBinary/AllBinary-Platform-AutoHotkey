; Generated Code Do Not Modify
; package org.allbinary.animation.caption

class CaptionAnimation extends Animation {
    f_animationInterface := JNull
    f_overlayAnimationInterface := JNull
    f_captionDx := 0
    f_captionDy := 0
    f_dx := 0
    f_dy := 0

    initFields_CaptionAnimation() {
    }
    jinit_CaptionAnimation_6(l_animationInterface, l_overlayAnimationInterface, l_captionDx, l_captionDy, l_dx, l_dy) {
        this.jinit_Animation_0()
        this.initFields_CaptionAnimation()
        this.f_animationInterface := l_animationInterface
        this.f_overlayAnimationInterface := l_overlayAnimationInterface
        this.f_captionDx := l_captionDx
        this.f_captionDy := l_captionDy
        this.f_dx := l_dx
        this.f_dy := l_dy
        return this
    }
    nextFrame_0() {
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_animationInterface.paintXY_3(l_graphics, JR.i32(l_x + this.f_captionDx), JR.i32(l_y + this.f_captionDy))
        this.f_overlayAnimationInterface.paintXY_3(l_graphics, JR.i32(JR.i32(l_x + this.f_captionDx) + this.f_dx), JR.i32(JR.i32(l_y + this.f_captionDy) + this.f_dy))
    }
    paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
        this.f_animationInterface.paintThreedXYZ_4(l_graphics, JR.i32(l_x + this.f_captionDx), JR.i32(l_y + this.f_captionDy), l_z)
        this.f_overlayAnimationInterface.paintThreedXYZ_4(l_graphics, JR.i32(JR.i32(l_x + this.f_captionDx) + this.f_dx), JR.i32(JR.i32(l_y + this.f_captionDy) + this.f_dy), l_z)
    }
}


