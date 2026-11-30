; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageScaleUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_anchor := 0
    f_imageBasicArrayList := JNull
    f_scaledImageBasicArrayList := JNull
    f_scaleXBasicArrayList := JNull
    f_scaleYBasicArrayList := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageScaleUtil")
            return
        ImageScaleUtil.f_instance := ImageScaleUtil().jinit_ImageScaleUtil_0()
    }

    initFields_ImageScaleUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_anchor := Anchor.f_TOP_LEFT
        this.f_imageBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_scaledImageBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_scaleXBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_scaleYBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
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
        l_originalAndroidImage := l_originalImage
        l_originalBitmap := l_originalAndroidImage.getBitmap_0()
        l_width := JR.d2i((JR.f32(JR.f32(l_originalBitmap.getWidth_0()) * l_scaleX)))
        l_height := JR.d2i((JR.f32(JR.f32(l_originalBitmap.getHeight_0()) * l_scaleY)))
        l_index := this.f_imageBasicArrayList.indexOf_1(l_originalImage)
        l_alreadyAvailable := false
        if ((l_index >= 0)) {
            l_scaleX2Float := this.f_scaleXBasicArrayList.get_1(l_index)
            l_scaleX2 := l_scaleX2Float.floatValue_0()
            l_scaleY2Float := this.f_scaleYBasicArrayList.get_1(l_index)
            l_scaleY2 := l_scaleY2Float.floatValue_0()
            if (((l_scaleX2 == l_scaleX) && (l_scaleY2 == l_scaleY))) {
                l_alreadyAvailable := true
            }
        }
        if (l_alreadyAvailable) {
            return this.f_scaledImageBasicArrayList.get_1(l_index)
        } else {
            l_scaledImage := this.getScaledImage_7(l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_width, l_height, l_cached)
            this.f_imageBasicArrayList.add_1(l_originalImage)
            this.f_scaledImageBasicArrayList.add_1(l_scaledImage)
            this.f_scaleXBasicArrayList.add_1(l_scaleX)
            this.f_scaleYBasicArrayList.add_1(l_scaleY)
            return l_scaledImage
        }
    }
    getScaledImage_7(l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_width, l_height, l_cached) {
        l_image := NullImage.f_NULL_IMAGE
        if (l_cached) {
            l_image := l_imageCache.get_3(JR.getClass(this).getName_0(), l_width, l_height)
        } else {
            l_image := l_imageCache.get_3(this.f_commonStrings.f_CREATE_IMAGE, l_width, l_height)
        }
        if (l_image.isMutable_0()) {
            l_matrix := Matrix().jinit_Matrix_0()
            this.scale_4(l_image, l_matrix, l_scaleX, l_scaleY)
            l_image.getGraphics_0().drawImage_4(l_originalImage, 0, 0, this.f_anchor)
            return l_image
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Not Mutable"))
        }
    }
    scale_4(l_image, l_matrix, l_scaleX, l_scaleY) {
        l_matrix.setScale_2(l_scaleX, l_scaleY)
        l_canvas := (l_image).getCanvas_0()
        l_canvas.concat_1(l_matrix)
    }
}


