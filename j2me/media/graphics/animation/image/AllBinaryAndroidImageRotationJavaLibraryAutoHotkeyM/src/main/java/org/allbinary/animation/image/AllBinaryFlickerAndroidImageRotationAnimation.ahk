; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AllBinaryFlickerAndroidImageRotationAnimation extends ImageBaseRotationAnimation {
    f_imageModifierUtil := JNull
    f_androidImageUtil := JNull
    f_matrix := JNull
    f_halfWidth := 0
    f_halfHeight := 0
    f_increment := 0
    f_originalImage := JNull

    initFields_AllBinaryFlickerAndroidImageRotationAnimation() {
        this.f_imageModifierUtil := ImageModifierUtil.getInstanceOrCreate_0()
        this.f_androidImageUtil := AndroidImageUtil.getInstance_0()
        this.f_matrix := Matrix().jinit_Matrix_0()
    }
    jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior) {
        this.jinit_ImageBaseRotationAnimation_4(l_image, l_angleInfo, l_totalAngle, l_animationBehavior)
        this.initFields_AllBinaryFlickerAndroidImageRotationAnimation()
        this.f_originalImage := l_originalImage
        this.f_halfWidth := ((l_image.getWidth_0() >> ((1) & 31)))
        this.f_halfHeight := ((l_image.getHeight_0() >> ((1) & 31)))
        this.f_increment := (this.f_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())
        return this
    }
    setBasicColorP_1(l_basicColor) {
        l_changed := false
        if (((this.getBasicColorP_0() == JNull) || (this.getBasicColorP_0().intValue_0() != l_basicColor.intValue_0()))) {
            this.f_imageModifierUtil.setColor_4(this.f_originalImage, this.getImage_0(), 0, l_basicColor)
            l_changed := true
        }
        super.setBasicColorP_1(l_basicColor)
        if (l_changed) {
            this.f_matrix.setRotate_3(JR.f32(0.0), JR.f32(this.f_halfWidth), JR.f32(this.f_halfHeight))
            this.updateImage_0()
        }
    }
    changeBasicColor_1(l_basicColor) {
        this.setBasicColorP_1(l_basicColor)
    }
    setAlpha_1(l_alpha) {
        l_changed := false
        if ((!JR.eq(this.f_alphaP, l_alpha))) {
            l_changed := true
        }
        super.setAlpha_1(l_alpha)
        this.f_imageModifierUtil.setAlpha_4(this.f_originalImage, this.getImage_0(), 0, this.f_alphaP)
        if (l_changed) {
            this.f_matrix.setRotate_3(JR.f32(0.0), JR.f32(this.f_halfWidth), JR.f32(this.f_halfHeight))
            this.updateImage_0()
        }
    }
    nextRotation_0() {
        super.nextRotation_0()
        this.f_matrix.setRotate_3(JR.f32(this.f_increment), JR.f32(this.f_halfWidth), JR.f32(this.f_halfHeight))
        this.updateImage_0()
    }
    previousRotation_0() {
        super.previousRotation_0()
        this.f_matrix.setRotate_3(JR.f32((-(this.f_increment))), JR.f32(this.f_halfWidth), JR.f32(this.f_halfHeight))
        this.updateImage_0()
    }
    updateImage_0() {
        this.f_androidImageUtil.rotate_4(this.getImage_0(), this.f_originalImage, this.f_matrix, this.f_imageModifierUtil.f_paint)
    }
    setFrame_1(l_index) {
        l_currentFrame := this.f_circularIndexUtil.getIndex_0()
        this.f_circularIndexUtil.setIndex_1(l_index)
        l_newFrame := this.f_circularIndexUtil.getIndex_0()
        this.f_angleInfo.adjustAngle_1(l_newFrame)
        this.f_matrix.setRotate_3(JR.f32(JR.f32((JR.i32(l_newFrame - l_currentFrame))) * JR.f32(this.f_increment)), JR.f32(this.f_halfWidth), JR.f32(this.f_halfHeight))
        this.updateImage_0()
    }
}


