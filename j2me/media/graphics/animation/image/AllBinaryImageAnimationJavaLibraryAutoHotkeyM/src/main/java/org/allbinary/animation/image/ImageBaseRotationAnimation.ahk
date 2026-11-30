; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageBaseRotationAnimation extends RotationAnimation {
    f_image := JNull
    f_anchor := 0

    initFields_ImageBaseRotationAnimation() {
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_ImageBaseRotationAnimation_4(l_image, l_angleInfo, l_totalAngle, l_animationBehavior) {
        this.jinit_RotationAnimation_3(l_angleInfo, CircularIndexUtil.createInstance_1(JR.idiv(l_totalAngle, l_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), l_animationBehavior)
        this.initFields_ImageBaseRotationAnimation()
        this.f_image := l_image
        return this
    }
    getAnimationSize_0() {
        return this.getSize_0()
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_graphics.drawImage_4(this.f_image, l_x, l_y, this.f_anchor)
    }
    getImage_0() {
        return this.f_image
    }
    getWidth_0() {
        return this.f_image.getWidth_0()
    }
    getHeight_0() {
        return this.f_image.getHeight_0()
    }
    close_0() {
        DisposalUtil.getInstance_0().disposeImage_1(this.f_image)
    }
    finalize_0() {
        DisposalUtil.getInstance_0().disposeImage_1(this.f_image)
    }
}


