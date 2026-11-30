; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImagesRatioUtil extends JObject {
    f_logUtil := JNull
    f_imageUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImagesRatioUtil")
            return
        ImagesRatioUtil.f_instance := ImagesRatioUtil().jinit_ImagesRatioUtil_0()
    }

    initFields_ImagesRatioUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_imageUtil := ImageUtil.getInstance_0()
    }
    static getInstance_0() {
        return ImagesRatioUtil.f_instance
    }
    jinit_ImagesRatioUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImagesRatioUtil()
        return this
    }
    isEqual_2(l_bufferedImageArray, l_totalImages) {
        l_end := l_totalImages
        if ((l_bufferedImageArray.Length < l_totalImages)) {
            l_end := l_bufferedImageArray.Length
        }
        l_ratio := (JR.fdiv(Float(l_bufferedImageArray[1].getWidth_0()), Float(l_bufferedImageArray[1].getHeight_0())))
        l_index := 1
        jforN69546 := true
        while ((jforN69546 ? (jforN69546 := false, true) : (l_index++, true)) && ((l_index < l_end))) {
            if ((l_ratio != (JR.fdiv(Float(l_bufferedImageArray[l_index + 1].getWidth_0()), Float(l_bufferedImageArray[l_index + 1].getHeight_0()))))) {
                return false
            }
        }
        return true
    }
    getAverage_2(l_bufferedImageArray, l_totalImages) {
        l_ratio := 0.0
        l_end := l_totalImages
        if ((l_bufferedImageArray.Length < l_totalImages)) {
            l_end := l_bufferedImageArray.Length
        }
        l_index := 0
        jforN69936 := true
        while ((jforN69936 ? (jforN69936 := false, true) : (l_index++, true)) && ((l_index < l_end))) {
            l_ratio := (l_ratio + (JR.fdiv(Float(l_bufferedImageArray[l_index + 1].getWidth_0()), Float(l_bufferedImageArray[l_index + 1].getHeight_0()))))
        }
        return (JR.fdiv(l_ratio, Float(l_end)))
    }
    fudge_2(l_bufferedImage, l_ratio) {
        l_imageRatio := (JR.fdiv(Float(l_bufferedImage.getWidth_0()), Float(l_bufferedImage.getHeight_0())))
        l_point := Point().jinit_Point_0()
        l_newHeight := l_bufferedImage.getHeight_0()
        l_newWidth := l_bufferedImage.getWidth_0()
        if ((l_ratio > l_imageRatio)) {
            l_newWidth := JR.d2i(((Float(l_bufferedImage.getHeight_0()) * l_ratio)))
            l_point.f_x := JR.idiv((JR.i32(l_newWidth - l_bufferedImage.getWidth_0())), 2)
        } else {
            l_newHeight := JR.d2i((JR.fdiv(Float(l_bufferedImage.getWidth_0()), l_ratio)))
            l_point.f_y := JR.idiv((JR.i32(l_newHeight - l_bufferedImage.getHeight_0())), 2)
        }
        l_commonLabels := CommonLabels.getInstance_0()
        this.f_logUtil.putF_3((((((((((l_commonLabels.f_WIDTH_LABEL . JR.str(l_bufferedImage.getWidth_0())) . " newWidth: ") . JR.str(l_newWidth)) . l_commonLabels.f_HEIGHT_LABEL) . JR.str(l_bufferedImage.getHeight_0())) . " newHeight: ") . JR.str(l_newHeight)) . " needed ratio: ") . JR.str((JR.fdiv(Float(l_newWidth), Float(l_newHeight))))), this, "fudge")
        l_newBufferedImage := this.f_imageUtil.create_2(l_newWidth, l_newHeight)
        l_g := l_newBufferedImage.createGraphics_0()
        if ((l_point.f_x > 0)) {
            l_firstColumnBufferedImage := l_bufferedImage.getSubimage_4(0, 0, 1, l_bufferedImage.getHeight_0())
            l_lastColumnBufferedImage := l_bufferedImage.getSubimage_4(JR.i32(l_bufferedImage.getWidth_0() - 1), 0, 1, l_bufferedImage.getHeight_0())
            this.f_logUtil.putF_3("Draw some columns to fill in gap", this, "fudge")
            l_index := 0
            jforN71326 := true
            while ((jforN71326 ? (jforN71326 := false, true) : (l_index++, true)) && ((l_index < l_point.f_x))) {
                l_g.drawImage_4(l_firstColumnBufferedImage, l_index, 0, JNull)
                l_g.drawImage_4(l_lastColumnBufferedImage, JR.i32(l_newWidth - l_index), 0, JNull)
            }
        }
        if ((l_point.f_y > 0)) {
            l_firstRowBufferedImage := l_bufferedImage.getSubimage_4(0, 0, l_bufferedImage.getWidth_0(), 1)
            l_lastRowBufferedImage := l_bufferedImage.getSubimage_4(0, JR.i32(l_bufferedImage.getHeight_0() - 1), l_bufferedImage.getWidth_0(), 1)
            this.f_logUtil.putF_3("Draw some rows to fill in gap", this, "fudge")
            l_index := 0
            jforN71767 := true
            while ((jforN71767 ? (jforN71767 := false, true) : (l_index++, true)) && ((l_index < l_point.f_y))) {
                l_g.drawImage_4(l_firstRowBufferedImage, 0, l_index, JNull)
                l_g.drawImage_4(l_lastRowBufferedImage, 0, JR.i32(l_newHeight - l_index), JNull)
            }
        }
        l_g.drawImage_6(l_bufferedImage, l_point.f_x, l_point.f_y, l_bufferedImage.getWidth_0(), l_bufferedImage.getHeight_0(), JNull)
        return l_newBufferedImage
    }
    fudge_3(l_bufferedImageArray, l_totalImages, l_ratio) {
        l_end := l_totalImages
        if ((l_bufferedImageArray.Length < l_totalImages)) {
            l_end := l_bufferedImageArray.Length
        }
        l_fudgedBufferedImageArray := JR.newArray(l_end, JNull)
        l_index := 0
        jforN72313 := true
        while ((jforN72313 ? (jforN72313 := false, true) : (l_index++, true)) && ((l_index < l_end))) {
            l_fudgedBufferedImageArray[l_index + 1] := this.fudge_2(l_bufferedImageArray[l_index + 1], l_ratio)
        }
        return l_fudgedBufferedImageArray
    }
}


