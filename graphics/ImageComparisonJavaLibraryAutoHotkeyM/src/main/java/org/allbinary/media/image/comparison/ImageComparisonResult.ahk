; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class ImageComparisonResult extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_bufferedImages := JNull
    f_name := JNull
    f_isSameHeight := false
    f_isSameWidth := false
    f_imageHeight := 0
    f_imageWidth := 0
    f_nonMatchingPixelVector := JNull
    f_frameOne := JNull
    f_frameTwo := JNull
    f_pixelsThatMatch := 0
    f_pixelsIgnored := 0
    f_tolerance := 0
    f_matchingPercent := 0.0

    initFields_ImageComparisonResult() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_bufferedImages := JR.newArray(2, JNull)
        this.f_matchingPercent := JR.f32(JR.i32(-(1)))
    }
    jinit_ImageComparisonResult_6(l_name, l_bufferedImage, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance) {
        this.jinit_JObject_0()
        this.initFields_ImageComparisonResult()
        this.f_name := l_name
        this.f_nonMatchingPixelVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_bufferedImages[1] := l_bufferedImage
        this.f_bufferedImages[2] := l_bufferedImage2
        this.f_frameOne := l_frameOne
        this.f_frameTwo := l_frameTwo
        this.setTolerance_1(0)
        l_imageHeight := l_bufferedImage.getHeight_0()
        l_imageWidth := l_bufferedImage.getWidth_0()
        if ((l_bufferedImage.getHeight_0() != l_bufferedImage2.getHeight_0())) {
            this.f_isSameHeight := false
            if ((l_imageHeight > l_bufferedImage2.getHeight_0())) {
                l_imageHeight := l_bufferedImage2.getHeight_0()
            }
        } else {
            this.f_isSameHeight := true
        }
        if ((l_bufferedImage.getWidth_0() != l_bufferedImage2.getWidth_0())) {
            this.f_isSameWidth := false
            if ((l_imageWidth > l_bufferedImage2.getWidth_0())) {
                l_imageWidth := l_bufferedImage2.getWidth_0()
            }
        } else {
            this.f_isSameWidth := true
        }
        this.f_imageWidth := l_imageWidth
        this.f_imageHeight := l_imageHeight
        if (((!this.f_isSameWidth) || (!this.f_isSameHeight))) {
            l_imageUtil := ImageUtil.getInstance_0()
            this.f_logUtil.putF_3("Images were not the same size? Most likely a resolution change.", this, this.f_commonStrings.f_CONSTRUCTOR)
            this.f_logUtil.putF_3(("1: " . l_imageUtil.toString_1(l_bufferedImage)), this, this.f_commonStrings.f_CONSTRUCTOR)
            this.f_logUtil.putF_3(("2: " . l_imageUtil.toString_1(l_bufferedImage2)), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    getMatchingPercent_0() {
        if ((this.f_matchingPercent == JR.f32(JR.i32(-(1))))) {
            this.f_matchingPercent := JR.f32(JR.fdiv(JR.f32(this.f_pixelsThatMatch), JR.f32((JR.i32(this.f_imageWidth * this.f_imageHeight)))))
        }
        return this.f_matchingPercent
    }
    add_1(l_pixel) {
        this.f_nonMatchingPixelVector.add_1(l_pixel)
    }
    getNonMatchingPixelVector_0() {
        return this.f_nonMatchingPixelVector
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1("ImageComparisonInfo: ").append_1(this.f_name).append_1(" Number Of Matching Pixels: ").appendint_1(this.f_pixelsThatMatch).append_1("`nNumber Of Non-Matching Pixels: ").appendint_1(this.getNonMatchingPixelVector_0().size_0()).append_1("`nNumber Of Pixels Ignored: ").appendint_1(this.f_pixelsIgnored).append_1("`nMatching Percentage: ").appendfloat_1(this.getMatchingPercent_0()).toString_0()
    }
    getBufferedImages_0() {
        return this.f_bufferedImages
    }
    getTolerance_0() {
        return this.f_tolerance
    }
    setTolerance_1(l_tolerance) {
        this.f_tolerance := l_tolerance
    }
    getFrameOne_0() {
        return this.f_frameOne
    }
    getFrameTwo_0() {
        return this.f_frameTwo
    }
}


