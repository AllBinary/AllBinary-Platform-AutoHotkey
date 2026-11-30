; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageScaleUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageScaleUtil")
            return
        ImageScaleUtil.f_instance := ImageScaleUtil().jinit_ImageScaleUtil_0()
    }

    initFields_ImageScaleUtil() {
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
        return l_originalImage
    }
}


