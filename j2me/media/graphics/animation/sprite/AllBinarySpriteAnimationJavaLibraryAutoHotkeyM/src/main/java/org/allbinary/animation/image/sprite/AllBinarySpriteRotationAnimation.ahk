; Generated Code Do Not Modify
; package org.allbinary.animation.image.sprite

class AllBinarySpriteRotationAnimation extends HackRotationSpriteIndexedAnimation {

    initFields_AllBinarySpriteRotationAnimation() {
    }
    jinit_AllBinarySpriteRotationAnimation_3(l_sprite, l_image, l_animationBehavior) {
        this.jinit_HackRotationSpriteIndexedAnimation_4(l_sprite, l_image, AngleInfo.getInstance_1(JR.i16((JR.idiv(AngleFactory.getInstance_0().f_TOTAL_ANGLE, l_sprite.getRawFrameCount_0())))), l_animationBehavior)
        this.initFields_AllBinarySpriteRotationAnimation()
        this.f_angleInfo.adjustAngle_1(this.f_sprite.getFrame_0())
        return this
    }
    nextRotation_0() {
        this.f_sprite.nextFrame_0()
        this.f_angleInfo.adjustAngle_1(this.f_sprite.getFrame_0())
    }
    previousRotation_0() {
        this.f_sprite.prevFrame_0()
        this.f_angleInfo.adjustAngle_1(this.f_sprite.getFrame_0())
    }
    setFrameByDirection_1(l_direction) {
        l_angle := this.f_directionUtil.getFrameAngle_1(l_direction)
        this.adjustFrameToAngle_1(l_angle)
    }
    setFrameToAngle_1(l_angle) {
        this.adjustFrameToAngle_1(l_angle)
    }
    setFrame_1(l_index) {
        this.f_sprite.setFrame_1(l_index)
        this.f_angleInfo.adjustAngle_1(this.getFrame_0())
    }
    adjustFrameToAngle_1(l_angle) {
        this.adjustFrame_1(l_angle.getValue_0())
    }
    adjustFrame_1(l_angle) {
        this.setFrame_1(this.f_frameUtil.getFrameForAngle_2(l_angle, this.f_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()))
    }
}


