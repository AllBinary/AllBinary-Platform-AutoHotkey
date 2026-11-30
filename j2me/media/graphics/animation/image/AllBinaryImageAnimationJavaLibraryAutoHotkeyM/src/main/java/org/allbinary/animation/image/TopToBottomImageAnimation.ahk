; Generated Code Do Not Modify
; package org.allbinary.animation.image

class TopToBottomImageAnimation extends ImageSegmentAnimation {
    f_currentHeight := 0
    f_anchor := 0

    initFields_TopToBottomImageAnimation() {
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_TopToBottomImageAnimation_3(l_image, l_sequenceArray, l_animationBehavior) {
        this.jinit_ImageSegmentAnimation_3(l_image, l_sequenceArray, l_animationBehavior)
        this.initFields_TopToBottomImageAnimation()
        this.f_currentHeight := 0
        if ((JR.eq(this.getSequence_0()[1], JR.i32(-(1))))) {
            this.setFrame_1(JR.i32(this.getSize_0() - 1))
        }
        return this
    }
    nextFrame_0() {
        if ((JR.eq(this.getSequence_0()[1], JR.i32(-(1))))) {
            super.previousFrame_0()
        } else {
            super.nextFrame_0()
        }
        this.update_0()
    }
    previousFrame_0() {
        if ((JR.eq(this.getSequence_0()[1], JR.i32(-(1))))) {
            super.nextFrame_0()
        } else {
            super.previousFrame_0()
        }
        this.update_0()
    }
    setFrame_1(l_index) {
        super.setFrame_1(l_index)
        this.update_0()
    }
    update_0() {
        this.f_currentHeight := JR.idiv(JR.i32(this.getDrawHeight_0() * this.getFrame_0()), this.getSize_0())
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_graphics.drawRegion_9(this.getImage_0(), this.getStartX_0(), this.getStartY_0(), this.getDrawWidth_0(), this.f_currentHeight, Sprite.f_TRANS_NONE, l_x, l_y, this.f_anchor)
    }
}


