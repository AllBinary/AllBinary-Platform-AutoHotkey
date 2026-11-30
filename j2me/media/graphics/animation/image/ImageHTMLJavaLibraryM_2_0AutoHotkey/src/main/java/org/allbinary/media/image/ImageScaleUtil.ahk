; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageScaleUtil extends JObject {
    f_playnUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageScaleUtil")
            return
        ImageScaleUtil.f_instance := ImageScaleUtil().jinit_ImageScaleUtil_0()
    }

    initFields_ImageScaleUtil() {
        this.f_playnUtil := HTMLPlaynUtil.getInstance_0()
    }
    static getInstance_0() {
        return ImageScaleUtil.f_instance
    }
    jinit_ImageScaleUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageScaleUtil()
        return this
    }
    createImage2_7(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached) {
        return this.createImage3_8(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, true)
    }
    createImage3_8(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable) {
        l_scaleX := JR.f32(JR.fdiv(l_scaleNominatorX, l_scaleDenominatorX))
        l_scaleY := JR.f32(JR.fdiv(l_scaleNominatorY, l_scaleDenominatorY))
        return this.createImage_5(l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_cached)
    }
    createImage_5(l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_cached) {
        return this.createImageInternal_3(l_originalImage, l_scaleX, l_scaleY)
    }
    createImageInternal_3(l_originalImage, l_scaleX, l_scaleY) {
        l_image := ImageCreationUtil.getInstance_0().createImageWH_2(JR.d2i((JR.f32(JR.f32(l_originalImage.getWidth_0()) * l_scaleX))), JR.d2i((JR.f32(JR.f32(l_originalImage.getHeight_0()) * l_scaleY))))
        if (l_image.isMutable_0()) {
            l_originalPlayNImage := JNull
            if (l_originalImage.isMutable_0()) {
                l_originalHTMLImage := l_originalImage
                l_originalPlayNImage := l_originalHTMLImage.getImage_0()
            } else {
                l_originalHTMLImage := l_originalImage
                l_originalPlayNImage := l_originalHTMLImage.getImage_0()
            }
            l_htmlImage := l_image
            l_canvasImage := l_htmlImage.getImage_0()
            l_canvas := this.f_playnUtil.getCanvas_1(l_canvasImage)
            l_canvas.drawScale_9(l_originalPlayNImage, 0, 0, l_image.getWidth_0(), l_image.getHeight_0(), 0, 0, l_originalImage.getWidth_0(), l_originalImage.getHeight_0())
            return l_image
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Not Mutable"))
        }
    }
}


