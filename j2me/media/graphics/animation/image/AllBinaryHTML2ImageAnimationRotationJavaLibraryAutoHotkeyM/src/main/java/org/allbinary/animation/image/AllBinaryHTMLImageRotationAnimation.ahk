; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AllBinaryHTMLImageRotationAnimation extends ImageBaseRotationAnimation {
    f_imageRotationUtil := JNull
    f_imageModifierUtil := JNull
    f_originalImage := JNull
    f_twoImages := JNull
    f_canvasSurfaceArray := JNull
    f_imageToShow := JNull
    f_bufferedImageIndex := 0
    f_alphaProcessor := JNull

    initFields_AllBinaryHTMLImageRotationAnimation() {
        this.f_imageRotationUtil := ImageRotationUtil.getInstance_0()
        this.f_imageModifierUtil := ImageModifierUtil.getInstanceOrCreate_0()
        this.f_twoImages := JR.newArray(2, JNull)
        this.f_canvasSurfaceArray := JR.newArray(2, JNull)
        this.f_alphaProcessor := AlphaBaseProcessor.getInstance_0()
    }
    jinit_AllBinaryHTMLImageRotationAnimation_5(l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior) {
        this.jinit_ImageBaseRotationAnimation_4(l_image, l_angleInfo, l_totalAngle, l_animationBehavior)
        this.initFields_AllBinaryHTMLImageRotationAnimation()
        this.f_originalImage := l_originalImage
        this.f_imageToShow := l_image
        this.f_twoImages[1] := l_image
        this.f_twoImages[2] := ImageCopyUtil.getInstance_0().createImage_1(l_image)
        this.f_canvasSurfaceArray[1] := this.getCanvasSurface_1(this.f_twoImages[1])
        this.f_canvasSurfaceArray[2] := this.getCanvasSurface_1(this.f_twoImages[2])
        return this
    }
    getCanvasSurface_1(l_image) {
        l_htmlImage := l_image
        l_canvasImage := l_htmlImage.getImage_0()
        l_playN := PlayN.getInstance_0()
        l_htmlGraphics := l_playN.graphics_0()
        l_canvas := l_htmlGraphics.get_1(l_canvasImage)
        l_canvas.translate_2(JR.idiv(this.f_originalImage.getWidth_0(), 2), JR.idiv(this.f_originalImage.getHeight_0(), 2))
        return l_canvas
    }
    setBasicColorP_1(l_basicColor) {
        l_changed := false
        if (((this.getBasicColorP_0() == JNull) || (this.getBasicColorP_0().intValue_0() != l_basicColor.intValue_0()))) {
            l_changed := true
        }
        super.setBasicColorP_1(l_basicColor)
        if (l_changed) {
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
    nextRotation_0() {
        super.nextRotation_0()
        this.updateImage_0()
    }
    previousRotation_0() {
        super.previousRotation_0()
        this.updateImage_0()
    }
    updateImage_0() {
        l_canvasSurface := this.f_canvasSurfaceArray[this.f_bufferedImageIndex + 1]
        l_canvasSurface.save_0()
        this.f_imageRotationUtil.rotateImageCanvasSurfaceClear_4(this.f_originalImage, this.f_twoImages[this.f_bufferedImageIndex + 1], l_canvasSurface, JR.i32(this.f_angleInfo.getAngle_0() + 90))
        this.f_alphaProcessor.setAlpha_4(this.f_imageModifierUtil, this.f_originalImage, this.f_twoImages[this.f_bufferedImageIndex + 1], this.f_alphaP)
        this.f_imageRotationUtil.drawImage_3(this.f_originalImage, this.f_imageToShow, l_canvasSurface)
        l_canvasSurface.restore_0()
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
}


