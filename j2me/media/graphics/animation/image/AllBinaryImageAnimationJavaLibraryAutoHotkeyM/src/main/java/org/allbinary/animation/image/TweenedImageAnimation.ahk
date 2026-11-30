; Generated Code Do Not Modify
; package org.allbinary.animation.image

class TweenedImageAnimation extends IndexedAnimation {
    f_image := JNull
    f_dx := 0
    f_dy := 0
    f_totalFrames := 0
    f_circularIndexUtil := JNull
    f_anchor := 0

    initFields_TweenedImageAnimation() {
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_TweenedImageAnimation_5(l_image, l_dx, l_dy, l_totalFrames, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_TweenedImageAnimation()
        this.f_image := l_image
        this.f_dx := l_dx
        this.f_dy := l_dy
        this.f_totalFrames := l_totalFrames
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(this.f_totalFrames)
        return this
    }
    getAnimationSize_0() {
        return this.getSize_0()
    }
    nextFrame_0() {
        this.f_circularIndexUtil.next_0()
    }
    previousFrame_0() {
        this.f_circularIndexUtil.previous_0()
    }
    setFrame_1(l_index) {
        this.f_circularIndexUtil.setIndex_1(l_index)
    }
    getFrame_0() {
        return this.f_circularIndexUtil.getIndex_0()
    }
    getSize_0() {
        return this.f_totalFrames
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_frame := this.getFrame_0()
        l_currentX := JR.i32(this.f_dx * l_frame)
        l_currentY := JR.i32(this.f_dy * l_frame)
        l_graphics.drawImage_4(this.f_image, JR.i32(l_x + l_currentX), JR.i32(l_y + l_currentY), this.f_anchor)
    }
    close_0() {
        DisposalUtil.getInstance_0().disposeImage_1(this.f_image)
    }
    finalize_0() {
        DisposalUtil.getInstance_0().disposeImage_1(this.f_image)
    }
}


