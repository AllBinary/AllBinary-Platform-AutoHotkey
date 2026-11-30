; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageCopyUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageCreationUtil := JNull
    f_anchor := 0
    f_gameFeatureFactory := JNull
    f_features := JNull
    f_NO_COPY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageCopyUtil")
            return
        ImageCopyUtil.f_instance := ImageCopyUtil().jinit_ImageCopyUtil_0()
    }

    initFields_ImageCopyUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_imageCreationUtil := ImageCreationUtil.getInstance_0()
        this.f_anchor := Anchor.f_TOP_LEFT
        this.f_gameFeatureFactory := GameFeatureFactory.getInstance_0()
        this.f_features := Features.getInstance_0()
        this.f_NO_COPY := "J2ME does not need to copy images after initial loading"
    }
    static getInstance_0() {
        return ImageCopyUtil.f_instance
    }
    jinit_ImageCopyUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageCopyUtil()
        return this
    }
    createImageForRotation_1(l_originalImage) {
        return this.createImage_1(l_originalImage)
    }
    createImage_1(l_originalImage) {
        if ((!this.f_features.isFeature_1(this.f_gameFeatureFactory.f_POST_IMAGE_LOADING_MODIFICATION))) {
            this.f_logUtil.put_4(this.f_NO_COPY, this, this.f_commonStrings.f_CONSTRUCTOR, Exception().jinit_Exception_0())
            return l_originalImage
        }
        l_image := this.f_imageCreationUtil.createImageWH_2(l_originalImage.getWidth_0(), l_originalImage.getHeight_0())
        if (l_image.isMutable_0()) {
            l_image.getGraphics_0().drawImage_4(l_originalImage, 0, 0, this.f_anchor)
            return l_image
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Not Mutable"))
        }
    }
    createImageScale_3(l_originalImage, l_canvasScale, l_resize) {
        if ((!this.f_features.isFeature_1(this.f_gameFeatureFactory.f_POST_IMAGE_LOADING_MODIFICATION))) {
            this.f_logUtil.put_4(this.f_NO_COPY, this, this.f_commonStrings.f_CONSTRUCTOR, Exception().jinit_Exception_0())
            return l_originalImage
        }
        l_newWidth := JR.d2i((JR.f32(JR.f32(l_originalImage.getWidth_0()) * l_canvasScale)))
        l_newHeight := JR.d2i((JR.f32(JR.f32(l_originalImage.getHeight_0()) * l_canvasScale)))
        if (l_resize) {
            if ((l_newWidth < l_newHeight)) {
                l_newWidth := l_newHeight
            }
            if ((l_newHeight < l_newWidth)) {
                l_newHeight := l_newWidth
            }
        }
        l_image := this.f_imageCreationUtil.createImageWH_2(l_newWidth, l_newHeight)
        if (l_image.isMutable_0()) {
            l_halfWidthDelta := JR.idiv((JR.i32(l_newWidth - l_originalImage.getWidth_0())), 2)
            l_halfHeightDelta := JR.idiv((JR.i32(l_newHeight - l_originalImage.getHeight_0())), 2)
            l_graphics := l_image.getGraphics_0()
            l_graphics.drawImage_4(l_originalImage, l_halfWidthDelta, l_halfHeightDelta, this.f_anchor)
            return l_image
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Not Mutable"))
        }
    }
}


