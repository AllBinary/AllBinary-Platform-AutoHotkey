; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageAnimation extends IndexedAnimation {
    f_image := JNull
    f_anchor := 0

    initFields_ImageAnimation() {
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_ImageAnimation_2(l_image, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_ImageAnimation()
        this.f_image := l_image
        return this
    }
    getAnimationSize_0() {
        return this.getSize_0()
    }
    nextFrame_0() {
    }
    previousFrame_0() {
    }
    setFrame_1(l_index) {
    }
    getFrame_0() {
        return 0
    }
    getSize_0() {
        return 1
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
    close_0() {
        DisposalUtil.getInstance_0().disposeImage_1(this.f_image)
    }
    finalize_0() {
        DisposalUtil.getInstance_0().disposeImage_1(this.f_image)
    }
}


