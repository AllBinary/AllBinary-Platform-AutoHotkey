; Generated Code Do Not Modify
; package org.allbinary.animation.image

class RightToLeftImageAnimation extends ImageSegmentAnimation {
    f_startWidth := 0
    f_currentWidth := 0
    f_anchor := 0

    initFields_RightToLeftImageAnimation() {
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_RightToLeftImageAnimation_2(l_image, l_animationBehavior) {
        this.jinit_ImageSegmentAnimation_3(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_animationBehavior)
        this.initFields_RightToLeftImageAnimation()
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
        this.f_startWidth := JR.idiv(JR.i32(this.getDrawWidth_0() * this.getFrame_0()), this.getSize_0())
        this.f_currentWidth := JR.i32(this.getDrawWidth_0() - this.f_startWidth)
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_graphics.drawRegion_9(this.getImage_0(), this.f_startWidth, this.getStartY_0(), this.f_currentWidth, this.getDrawHeight_0(), Sprite.f_TRANS_NONE, JR.i32(l_x + this.f_startWidth), l_y, this.f_anchor)
    }
}


