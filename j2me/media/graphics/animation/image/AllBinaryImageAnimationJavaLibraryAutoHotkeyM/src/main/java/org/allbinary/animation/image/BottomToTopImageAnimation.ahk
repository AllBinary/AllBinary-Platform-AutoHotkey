; Generated Code Do Not Modify
; package org.allbinary.animation.image

class BottomToTopImageAnimation extends ImageSegmentAnimation {
    f_startHeight := 0
    f_currentHeight := 0
    f_anchor := 0

    initFields_BottomToTopImageAnimation() {
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_BottomToTopImageAnimation_2(l_image, l_animationBehavior) {
        this.jinit_ImageSegmentAnimation_3(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_animationBehavior)
        this.initFields_BottomToTopImageAnimation()
        this.setFrame_1(JR.i32(this.getSize_0() - 1))
        return this
    }
    nextFrame_0() {
        super.previousFrame_0()
        this.update_0()
    }
    previousFrame_0() {
        super.nextFrame_0()
        this.update_0()
    }
    setFrame_1(l_index) {
        super.setFrame_1(l_index)
        this.update_0()
    }
    update_0() {
        this.f_startHeight := JR.idiv(JR.i32(this.getDrawHeight_0() * this.getFrame_0()), this.getSize_0())
        this.f_currentHeight := JR.i32(this.getDrawHeight_0() - this.f_startHeight)
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_graphics.drawRegion_9(this.getImage_0(), this.getStartX_0(), this.f_startHeight, this.getDrawWidth_0(), this.f_currentHeight, Sprite.f_TRANS_NONE, l_x, JR.i32(l_y + this.f_startHeight), this.f_anchor)
    }
}


