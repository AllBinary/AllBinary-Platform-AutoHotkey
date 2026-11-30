; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageArrayBaseRotationAnimation extends RotationAnimation {
    f_imageModifierUtil := JNull
    f_originalImageArray := JNull
    f_imageArray := JNull
    f_currentImage := JNull
    f_totalFrames := 0
    f_anchor := 0

    initFields_ImageArrayBaseRotationAnimation() {
        this.f_imageModifierUtil := ImageModifierUtil.getInstanceOrCreate_0()
        this.f_imageArray := NullImage.f_NULL_IMAGE_ARRAY
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    jinit_ImageArrayBaseRotationAnimation_3(l_originalImageArray, l_angleInfo, l_animationBehavior) {
        this.jinit_RotationAnimation_3(l_angleInfo, CircularIndexUtil.createInstance_1(JR.idiv(360, l_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), l_animationBehavior)
        this.initFields_ImageArrayBaseRotationAnimation()
        this.f_originalImageArray := l_originalImageArray
        this.setImageArray_1(this.f_imageModifierUtil.getImageArray_1(l_originalImageArray))
        this.f_currentImage := this.f_imageArray[this.f_circularIndexUtil.getIndex_0() + 1]
        return this
    }
    getAnimationSize_0() {
        return this.getSize_0()
    }
    setAlpha_1(l_alpha) {
        if ((!JR.eq(this.f_alphaP, l_alpha))) {
            super.setAlpha_1(l_alpha)
            this.f_imageModifierUtil.reset_0()
            l_index := this.f_circularIndexUtil.getIndex_0()
            this.f_imageModifierUtil.setAlpha_4(this.f_originalImageArray[l_index + 1], this.f_imageArray[l_index + 1], l_index, this.f_alphaP)
        }
    }
    nextRotation_0() {
        super.nextRotation_0()
        l_index := this.f_circularIndexUtil.getIndex_0()
        this.f_imageModifierUtil.setAlpha_4(this.f_originalImageArray[l_index + 1], this.f_imageArray[l_index + 1], l_index, this.f_alphaP)
        this.f_currentImage := this.f_imageArray[l_index + 1]
    }
    previousRotation_0() {
        super.previousRotation_0()
        l_index := this.f_circularIndexUtil.getIndex_0()
        this.f_imageModifierUtil.setAlpha_4(this.f_originalImageArray[l_index + 1], this.f_imageArray[l_index + 1], l_index, this.f_alphaP)
        this.f_currentImage := this.f_imageArray[l_index + 1]
    }
    setFrame_1(l_index2) {
        super.setFrame_1(l_index2)
        l_index := this.f_circularIndexUtil.getIndex_0()
        this.f_imageModifierUtil.setAlpha_4(this.f_originalImageArray[l_index + 1], this.f_imageArray[l_index + 1], l_index, this.f_alphaP)
        this.f_currentImage := this.f_imageArray[l_index + 1]
    }
    setSequence_1(l_sequence) {
    }
    getSequence_0() {
        return PrimitiveIntUtil.getArrayInstance_0()
    }
    setImageArray_1(l_imageArray) {
        this.f_imageArray := l_imageArray
        this.f_totalFrames := l_imageArray.Length
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(this.f_totalFrames)
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_graphics.drawImage_4(this.f_currentImage, l_x, l_y, this.f_anchor)
    }
    close_0() {
        l_disposalUtil := DisposalUtil.getInstance_0()
        l_size2 := this.f_imageArray.Length
        l_index := 0
        jforN75169 := true
        while ((jforN75169 ? (jforN75169 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_disposalUtil.disposeImage_1(this.f_imageArray[l_index + 1])
        }
        l_size := this.f_originalImageArray.Length
        l_index := 0
        jforN75338 := true
        while ((jforN75338 ? (jforN75338 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_disposalUtil.disposeImage_1(this.f_originalImageArray[l_index + 1])
        }
        l_disposalUtil.disposeImage_1(this.f_currentImage)
    }
    finalize_0() {
        l_disposalUtil := DisposalUtil.getInstance_0()
        l_size2 := this.f_imageArray.Length
        l_index := 0
        jforN75628 := true
        while ((jforN75628 ? (jforN75628 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_disposalUtil.disposeImage_1(this.f_imageArray[l_index + 1])
        }
        l_size := this.f_originalImageArray.Length
        l_index := 0
        jforN75797 := true
        while ((jforN75797 ? (jforN75797 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_disposalUtil.disposeImage_1(this.f_originalImageArray[l_index + 1])
        }
        l_disposalUtil.disposeImage_1(this.f_currentImage)
    }
}


