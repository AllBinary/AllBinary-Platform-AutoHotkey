; Generated Code Do Not Modify
; package org.allbinary.media.image.search

class ImageComparisonSearch extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_isSameHeight := false
    f_isSameWidth := false
    f_pixelsThatMatch := 0
    f_pixelsIgnored := 0
    f_imageHeight := 0
    f_imageWidth := 0
    f_tolerance := 0
    f_nonMatchingPixelVector := JNull
    f_bufferedImages := JNull
    f_matchingPercent := 0.0

    initFields_ImageComparisonSearch() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_matchingPercent := JR.f32(JR.i32(-(1)))
    }
    jinit_ImageComparisonSearch_3(l_bufferedImage, l_bufferedImage2, l_tolerance) {
        this.jinit_JObject_0()
        this.initFields_ImageComparisonSearch()
        this.f_nonMatchingPixelVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.setBufferedImages_1(JR.newArray(2, JNull))
        this.getBufferedImages_0()[1] := l_bufferedImage
        this.getBufferedImages_0()[2] := l_bufferedImage2
        this.f_imageHeight := l_bufferedImage.getHeight_0()
        this.f_imageWidth := l_bufferedImage.getWidth_0()
        if ((l_bufferedImage.getHeight_0() != l_bufferedImage2.getHeight_0())) {
            this.f_isSameHeight := false
            if ((this.f_imageHeight > l_bufferedImage2.getHeight_0())) {
                this.f_imageHeight := l_bufferedImage2.getHeight_0()
            }
        } else {
            this.f_isSameHeight := true
        }
        if ((l_bufferedImage.getWidth_0() != l_bufferedImage2.getWidth_0())) {
            this.f_isSameWidth := false
            if ((this.f_imageWidth > l_bufferedImage2.getWidth_0())) {
                this.f_imageWidth := l_bufferedImage2.getWidth_0()
            }
        } else {
            this.f_isSameWidth := true
        }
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
        return (((((((("ImageComparisonInfo: " . " Number Of Matching Pixels: ") . JR.str(this.f_pixelsThatMatch)) . "`nNumber Of Non-Matching Pixels: ") . JR.str(this.getNonMatchingPixelVector_0().size_0())) . "`nNumber Of Pixels Ignored: ") . JR.str(this.f_pixelsIgnored)) . "`nMatching Percentage: ") . JR.floatString(this.getMatchingPercent_0()))
    }
    getBufferedImages_0() {
        return this.f_bufferedImages
    }
    setBufferedImages_1(l_bufferedImages) {
        this.f_bufferedImages := l_bufferedImages
    }
    getTolerance_0() {
        return this.f_tolerance
    }
    setTolerance_1(l_tolerance) {
        this.f_tolerance := l_tolerance
    }
}


