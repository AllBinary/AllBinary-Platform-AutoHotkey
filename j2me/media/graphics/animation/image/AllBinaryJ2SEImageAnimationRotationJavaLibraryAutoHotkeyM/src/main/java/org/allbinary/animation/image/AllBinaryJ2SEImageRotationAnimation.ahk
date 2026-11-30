; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AllBinaryJ2SEImageRotationAnimation extends ImageBaseRotationAnimation {
    f_imageRotationUtil := JNull
    f_imageModifierUtil := JNull
    f_realOriginalImage := JNull
    f_originalImageArray := JNull
    f_twoImages := JNull
    f_imageToShow := JNull
    f_bufferedImageIndex := 0
    f_lastScaleX := 0.0
    f_lastScaleY := 0.0
    f_scaleX := 0.0
    f_scaleY := 0.0
    f_maxScaleX := 0.0
    f_maxScaleY := 0.0
    f_alphaProcessor := JNull
    f_setColorProcessor := JNull
    f_changeColorProcessor := JNull
    f_scaleProcessor := JNull

    initFields_AllBinaryJ2SEImageRotationAnimation() {
        this.f_imageRotationUtil := ImageRotationUtil.getInstance_0()
        this.f_imageModifierUtil := ImageModifierUtil.getInstanceOrCreate_0()
        this.f_originalImageArray := JR.newArray(1, JNull)
        this.f_twoImages := JR.newArray(2, JNull)
        this.f_lastScaleX := JR.f32(1.0)
        this.f_lastScaleY := JR.f32(1.0)
        this.f_scaleX := JR.f32(1.0)
        this.f_scaleY := JR.f32(1.0)
        this.f_alphaProcessor := ModifierBaseProcessor.getInstance_0()
        this.f_setColorProcessor := ModifierBaseProcessor.getInstance_0()
        this.f_changeColorProcessor := ModifierBaseProcessor.getInstance_0()
        this.f_scaleProcessor := ScaleProcessor.getInstance_0()
    }
    jinit_AllBinaryJ2SEImageRotationAnimation_5(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior) {
        this.jinit_ImageBaseRotationAnimation_4(l_image, l_angleInfo, l_totalAngle, l_animationBehavior)
        this.initFields_AllBinaryJ2SEImageRotationAnimation()
        this.f_realOriginalImage := l_originalImage
        this.f_originalImageArray[1] := l_originalImage
        this.f_imageToShow := l_image
        this.f_twoImages[1] := l_image
        this.f_twoImages[2] := ImageCopyUtil.getInstance_0().createImageForRotation_1(l_image)
        return this
    }
    setBasicColorP_1(l_basicColor) {
        l_changed := false
        if (((this.getBasicColorP_0() == JNull) || (this.getBasicColorP_0().intValue_0() != l_basicColor.intValue_0()))) {
            l_changed := true
        }
        super.setBasicColorP_1(l_basicColor)
        if (l_changed) {
            this.f_setColorProcessor := SetColorProcessor.getInstance_0()
            this.updateImage_0()
        }
    }
    changeBasicColor_1(l_basicColor) {
        l_changed := false
        if (((this.getChangeBasicColor_0() == JNull) || (this.getChangeBasicColor_0().intValue_0() != l_basicColor.intValue_0()))) {
            l_changed := true
        }
        super.changeBasicColor_1(l_basicColor)
        if (l_changed) {
            this.f_changeColorProcessor := ChangeColorProcessor.getInstance_0()
            this.updateImage_0()
        }
    }
    setAlpha_1(l_alpha) {
        l_changed := false
        if ((!JR.eq(this.f_alphaP, l_alpha))) {
            l_changed := true
        }
        super.setAlpha_1(l_alpha)
        if (l_changed) {
            this.f_alphaProcessor := AlphaProcessor.getInstance_0()
            this.updateImage_0()
        }
    }
    setScale_2(l_scaleX, l_scaleY) {
        this.f_scaleX := l_scaleX
        this.f_scaleY := l_scaleY
        if (((this.f_scaleX != this.f_lastScaleX) || (this.f_scaleY != this.f_lastScaleY))) {
            this.f_scaleProcessor.update_8(this.f_realOriginalImage, this.f_originalImageArray, this.f_twoImages, this.f_bufferedImageIndex, this.f_scaleX, this.f_scaleY, this.f_maxScaleX, this.f_maxScaleY)
            this.updateImage_0()
        }
        this.f_lastScaleX := this.f_scaleX
        this.f_lastScaleY := this.f_scaleY
    }
    setMaxScale_2(l_maxScaleX, l_maxScaleY) {
        this.f_maxScaleX := l_maxScaleX
        this.f_maxScaleY := l_maxScaleY
        this.f_scaleProcessor.update_8(this.f_realOriginalImage, this.f_originalImageArray, this.f_twoImages, this.f_bufferedImageIndex, this.f_scaleX, this.f_scaleY, this.f_maxScaleX, this.f_maxScaleY)
        this.updateImage_0()
    }
    nextRotation_0() {
        super.nextRotation_0()
        this.updateImage_0()
    }
    previousRotation_0() {
        super.previousRotation_0()
        this.updateImage_0()
    }
    updateImage_0() {
        this.f_imageRotationUtil.rotateImage_3(this.f_originalImageArray[1], this.f_twoImages[this.f_bufferedImageIndex + 1], JR.i32(this.f_angleInfo.getAngle_0() + 90))
        this.f_alphaProcessor.updateAlpha_5(this.f_imageModifierUtil, NullImage.f_NULL_IMAGE, this.f_twoImages[this.f_bufferedImageIndex + 1], 0, this.f_alphaP)
        this.f_setColorProcessor.updateColor_5(this.f_imageModifierUtil, NullImage.f_NULL_IMAGE, this.f_twoImages[this.f_bufferedImageIndex + 1], 0, this.f_basicColor)
        this.f_changeColorProcessor.updateColor_5(this.f_imageModifierUtil, NullImage.f_NULL_IMAGE, this.f_twoImages[this.f_bufferedImageIndex + 1], 0, this.f_changeBasicColorP)
        this.swap_0()
    }
    setFrame_1(l_index) {
        super.setFrame_1(l_index)
        this.updateImage_0()
    }
    swap_0() {
        this.f_imageToShow := this.f_twoImages[this.f_bufferedImageIndex + 1]
        if ((this.f_bufferedImageIndex == 0)) {
            this.f_bufferedImageIndex := 1
        } else {
            this.f_bufferedImageIndex := 0
        }
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_graphics.drawImage_4(this.f_imageToShow, l_x, l_y, this.f_anchor)
    }
    close_0() {
        super.close_0()
        l_disposalUtil := DisposalUtil.getInstance_0()
        l_size2 := this.f_twoImages.Length
        l_index := 0
        jforN77884 := true
        while ((jforN77884 ? (jforN77884 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_disposalUtil.disposeImage_1(this.f_twoImages[l_index + 1])
        }
        l_size := this.f_originalImageArray.Length
        l_index := 0
        jforN78053 := true
        while ((jforN78053 ? (jforN78053 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_disposalUtil.disposeImage_1(this.f_originalImageArray[l_index + 1])
        }
        l_disposalUtil.disposeImage_1(this.f_realOriginalImage)
        l_disposalUtil.disposeImage_1(this.f_imageToShow)
    }
    finalize_0() {
        super.finalize_0()
        l_disposalUtil := DisposalUtil.getInstance_0()
        l_size2 := this.f_twoImages.Length
        l_index := 0
        jforN78403 := true
        while ((jforN78403 ? (jforN78403 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_disposalUtil.disposeImage_1(this.f_twoImages[l_index + 1])
        }
        l_size := this.f_originalImageArray.Length
        l_index := 0
        jforN78572 := true
        while ((jforN78572 ? (jforN78572 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_disposalUtil.disposeImage_1(this.f_originalImageArray[l_index + 1])
        }
        l_disposalUtil.disposeImage_1(this.f_realOriginalImage)
        l_disposalUtil.disposeImage_1(this.f_imageToShow)
    }
}


