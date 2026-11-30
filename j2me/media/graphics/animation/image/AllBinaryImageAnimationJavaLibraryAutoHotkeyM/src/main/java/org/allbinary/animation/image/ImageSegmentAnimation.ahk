; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageSegmentAnimation extends ImageAnimation {
    f_startX := 0
    f_startY := 0
    f_drawWidth := 0
    f_drawHeight := 0
    f_circularIndexUtil := JNull
    f_sequenceArray := JNull

    initFields_ImageSegmentAnimation() {
    }
    jinit_ImageSegmentAnimation_3(l_image, l_sequenceArray, l_animationBehavior) {
        this.jinit_ImageAnimation_2(l_image, l_animationBehavior)
        this.initFields_ImageSegmentAnimation()
        this.f_startX := 0
        this.f_startY := 0
        this.f_drawWidth := this.getImage_0().getWidth_0()
        this.f_drawHeight := this.getImage_0().getHeight_0()
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(this.f_drawHeight)
        this.f_sequenceArray := l_sequenceArray
        return this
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
        return this.f_circularIndexUtil.getSize_0()
    }
    setSequence_1(l_sequenceArray) {
        this.f_sequenceArray := l_sequenceArray
    }
    getSequence_0() {
        return this.f_sequenceArray
    }
    paintXY_3(l_graphics, l_x, l_y) {
    }
    getStartX_0() {
        return this.f_startX
    }
    setStartX_1(l_startX) {
        this.f_startX := l_startX
    }
    getStartY_0() {
        return this.f_startY
    }
    setStartY_1(l_startY) {
        this.f_startY := l_startY
    }
    getDrawWidth_0() {
        return this.f_drawWidth
    }
    setDrawWidth_1(l_drawWidth) {
        this.f_drawWidth := l_drawWidth
    }
    getDrawHeight_0() {
        return this.f_drawHeight
    }
    setDrawHeight_1(l_drawHeight) {
        this.f_drawHeight := l_drawHeight
    }
}


