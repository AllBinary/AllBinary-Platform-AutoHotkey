; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageScaleUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageCopyUtil := JNull
    f_gameFeatureFactory := JNull
    f_features := JNull
    f_NO_COPY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageScaleUtil")
            return
        ImageScaleUtil.f_instance := ImageScaleUtil().jinit_ImageScaleUtil_0()
    }

    initFields_ImageScaleUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_imageCopyUtil := ImageCopyUtil.getInstance_0()
        this.f_gameFeatureFactory := GameFeatureFactory.getInstance_0()
        this.f_features := Features.getInstance_0()
        this.f_NO_COPY := "SWT should not copy images after initial loading as the alpha is not honored"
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
        if ((!this.f_features.isFeature_1(this.f_gameFeatureFactory.f_POST_IMAGE_LOADING_MODIFICATION))) {
            this.f_logUtil.putF_3(this.f_NO_COPY, this, this.f_commonStrings.f_CONSTRUCTOR)
            return l_originalImage
        }
        l_width := l_originalImage.getWidth_0()
        l_height := l_originalImage.getHeight_0()
        l_scaleX := JR.f32(JR.fdiv(l_scaleNominatorX, l_scaleDenominatorX))
        l_scaleY := JR.f32(JR.fdiv(l_scaleNominatorY, l_scaleDenominatorY))
        l_scaledImage := this.f_imageCopyUtil.createImageWH_4(l_originalImage, JR.d2i((JR.f32(l_scaleX * JR.f32(l_width)))), JR.d2i((JR.f32(l_scaleY * JR.f32(l_height)))), l_mutable)
        return l_scaledImage
    }
    scale2_8(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY) {
        this.scale_9(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY, true)
    }
    scale_9(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY, l_mutable) {
        l_width := l_originalImage.getWidth_0()
        l_height := l_originalImage.getHeight_0()
        l_scaledImage := this.f_imageCopyUtil.createImageWH_4(l_originalImage, JR.d2i((JR.f32(l_scaleX * JR.f32(l_width)))), JR.d2i((JR.f32(l_scaleY * JR.f32(l_height)))), l_mutable)
        l_originalImageArray[1] := l_scaledImage
    }
}


