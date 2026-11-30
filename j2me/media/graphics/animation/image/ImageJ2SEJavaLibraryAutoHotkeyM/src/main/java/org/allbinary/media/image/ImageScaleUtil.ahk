; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageScaleUtil extends JObject {
    f_imageUtil := JNull
    f_imageJ2SEUtil := JNull
    f_imageCreationUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageScaleUtil")
            return
        ImageScaleUtil.f_instance := ImageScaleUtil().jinit_ImageScaleUtil_0()
    }

    initFields_ImageScaleUtil() {
        this.f_imageUtil := ImageUtil.getInstance_0()
        this.f_imageJ2SEUtil := ImageJ2SEUtil.getInstance_0()
        this.f_imageCreationUtil := ImageCreationUtil.getInstance_0()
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
        l_width := l_originalImage.getWidth_0()
        l_height := l_originalImage.getHeight_0()
        l_scaleX := JR.f32(JR.fdiv(l_scaleNominatorX, l_scaleDenominatorX))
        l_scaleY := JR.f32(JR.fdiv(l_scaleNominatorY, l_scaleDenominatorY))
        l_image := JNull
        if (l_cached) {
            l_image := l_imageCache.get_3(JR.getClass(this).getName_0(), JR.d2i((JR.f32(JR.f32(l_width) * l_scaleX))), JR.d2i((JR.f32(JR.f32(l_height) * l_scaleY))))
        } else {
            l_image := l_imageCache.get_3("createImage", JR.d2i((JR.f32(JR.f32(l_width) * l_scaleX))), JR.d2i((JR.f32(JR.f32(l_height) * l_scaleY))))
        }
        this.scale_5(l_originalImage, l_image, l_scaleX, l_scaleY, true)
        return l_image
    }
    scale2_8(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY) {
        if (((JR.f32(l_maxScaleX * JR.f32(l_originalImage.getWidth_0())) > JR.f32(l_originalImageArray[1].getWidth_0())) || (JR.f32(l_maxScaleY * JR.f32(l_originalImage.getHeight_0())) > JR.f32(l_originalImageArray[1].getHeight_0())))) {
            l_originalImageArray[1] := this.f_imageCreationUtil.createImage_4(l_originalImage.getWidth_0(), l_originalImage.getHeight_0(), l_maxScaleX, l_maxScaleY)
        }
        this.scale_5(l_originalImage, l_originalImageArray[1], l_scaleX, l_scaleY, false)
    }
    scale_5(l_originalImage, l_newMaxSizeImage, l_scaleX, l_scaleY, l_clear) {
        l_bufferedImage := this.f_imageUtil.getBufferedImage_1(l_originalImage)
        l_newBufferedImage := this.f_imageUtil.getBufferedImage_1(l_newMaxSizeImage)
        l_at := AffineTransform.getScaleInstance_2(l_scaleX, l_scaleY)
        l_g := l_newBufferedImage.createGraphics_0()
        if (l_clear) {
            l_g.setBackground_1(this.f_imageJ2SEUtil.f_TRANSPARENT_COLOR)
            l_g.clearRect_4(0, 0, l_newBufferedImage.getWidth_0(), l_newBufferedImage.getHeight_0())
        }
        l_g.drawRenderedImage_2(l_bufferedImage, l_at)
        l_g.dispose_0()
    }
}


