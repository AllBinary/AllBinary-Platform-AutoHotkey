; Generated Code Do Not Modify
; package org.allbinary.animation.image.sprite

class HackRotationSpriteIndexedAnimation extends RotationAnimation {
    f_sprite := JNull
    f_image := JNull

    initFields_HackRotationSpriteIndexedAnimation() {
    }
    jinit_HackRotationSpriteIndexedAnimation_4(l_sprite, l_image, l_angleInfo, l_animationBehavior) {
        this.jinit_RotationAnimation_3(l_angleInfo, CircularIndexUtil.createInstance_1(JR.idiv(360, l_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), l_animationBehavior)
        this.initFields_HackRotationSpriteIndexedAnimation()
        this.f_sprite := l_sprite
        this.f_image := l_image
        return this
    }
    getAnimationSize_0() {
        return this.getSize_0()
    }
    paintFrame_4(l_g, l_frame, l_x, l_y) {
        this.setFrame_1(l_frame)
        this.paintXY_3(l_g, l_x, l_y)
    }
    paintXY_3(l_g, l_x, l_y) {
        this.f_sprite.setPosition_2(l_x, l_y)
        this.paint_1(l_g)
    }
    paint_1(l_g) {
        this.f_sprite.paint_1(l_g)
    }
    nextRotation_0() {
        this.f_sprite.nextFrame_0()
    }
    previousRotation_0() {
        this.f_sprite.prevFrame_0()
    }
    getSize_0() {
        return this.f_sprite.getRawFrameCount_0()
    }
    setFrame_1(l_frame) {
        this.f_sprite.setFrame_1(l_frame)
    }
    getFrame_0() {
        return this.f_sprite.getFrame_0()
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
}


