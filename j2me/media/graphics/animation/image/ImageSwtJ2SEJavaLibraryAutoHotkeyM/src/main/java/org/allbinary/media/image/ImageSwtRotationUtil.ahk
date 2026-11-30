; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageSwtRotationUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_imageUtil := JNull
    f_gameFeatureFactory := JNull
    f_features := JNull
    f_NO_COPY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageSwtRotationUtil")
            return
        ImageSwtRotationUtil.f_instance := ImageSwtRotationUtil().jinit_ImageSwtRotationUtil_0()
    }

    initFields_ImageSwtRotationUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_imageUtil := ImageUtil.getInstance_0()
        this.f_gameFeatureFactory := GameFeatureFactory.getInstance_0()
        this.f_features := Features.getInstance_0()
        this.f_NO_COPY := "SWT should not copy images after initial loading as the alpha is not honored"
    }
    static getInstance_0() {
        return ImageSwtRotationUtil.f_instance
    }
    jinit_ImageSwtRotationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageSwtRotationUtil()
        return this
    }
    getRotatedImage_2(l_bufferedImage, l_totalAngle) {
        if ((!this.f_features.isFeature_1(this.f_gameFeatureFactory.f_POST_IMAGE_LOADING_MODIFICATION))) {
            this.f_logUtil.putF_3(this.f_NO_COPY, this, this.f_commonStrings.f_CONSTRUCTOR)
            return l_bufferedImage
        }
        return l_bufferedImage
    }
    getRotatedImage2_4(l_bufferedImage, l_newBufferedImage, l_gc, l_angle) {
        if ((!this.f_features.isFeature_1(this.f_gameFeatureFactory.f_POST_IMAGE_LOADING_MODIFICATION))) {
            this.f_logUtil.putF_3(this.f_NO_COPY, this, this.f_commonStrings.f_CONSTRUCTOR)
            return l_bufferedImage
        }
        return l_bufferedImage
    }
    rotateImage_4(l_originalSwtImage, l_newSwtImage, l_gc, l_totalAngle) {
        return this.getRotatedImage2_4(l_originalSwtImage, l_newSwtImage, l_gc, l_totalAngle)
    }
    getRotatedImageSWT_4(l_bufferedImage, l_newSwtImage, l_gc, l_totalAngle) {
        return this.getRotatedImage2_4(l_bufferedImage, l_newSwtImage, l_gc, l_totalAngle)
    }
    getRotatedImages_3(l_bufferedImage, l_numberOfFrames, l_totalAngle) {
        l_bufferedImageArray := JR.newArray(l_numberOfFrames, JNull)
        l_angle := 0
        l_size := l_bufferedImageArray.Length
        l_index := 0
        jforN76495 := true
        while ((jforN76495 ? (jforN76495 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_angle := JR.i32((JR.idiv(l_totalAngle, l_size)) * l_index)
            l_bufferedImageArray[l_index + 1] := this.getRotatedImage_2(l_bufferedImage, l_angle)
        }
        return l_bufferedImageArray
    }
    createSpriteImage_1(l_bufferedImageArray) {
        l_columns := 9
        l_rows := 0
        l_size := l_bufferedImageArray.Length
        if ((l_size < l_columns)) {
            l_columns := l_size
        }
        l_rows := (JR.idiv(l_size, l_columns))
        if ((Mod(l_size, l_columns) != 0)) {
            l_rows++
        }
        l_firstBufferedImage := l_bufferedImageArray[1]
        l_imageData := l_firstBufferedImage.getImageData_0()
        l_bufferedImage := this.f_imageUtil.create_2(JR.i32(l_imageData.f_width * l_columns), JR.i32(l_imageData.f_height * l_rows))
        l_gc := GC().jinit_GC_1(l_bufferedImage)
        l_gc.setAntialias_1(SWT.f_ON)
        l_gc.setInterpolation_1(SWT.f_HIGH)
        l_columnIndex := 0
        l_rowIndex := 0
        l_nextBufferedImage := JNull
        l_index := 0
        jforN77486 := true
        while ((jforN77486 ? (jforN77486 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if (((JR.idiv(l_index, 9) != 0) && (Mod(l_index, 9) == 0))) {
                l_rowIndex++
                l_columnIndex := 0
            }
            l_nextBufferedImage := l_bufferedImageArray[l_index + 1]
            l_imageData := l_nextBufferedImage.getImageData_0()
            l_gc.drawImage_9(l_bufferedImage, 0, 0, l_bufferedImage.getBounds_0().f_width, l_bufferedImage.getBounds_0().f_height, JR.i32(l_imageData.f_width * l_columnIndex), JR.i32(l_imageData.f_height * l_rowIndex), l_imageData.f_width, l_imageData.f_height)
            l_columnIndex++
        }
        l_gc.dispose_0()
        return l_bufferedImage
    }
}


