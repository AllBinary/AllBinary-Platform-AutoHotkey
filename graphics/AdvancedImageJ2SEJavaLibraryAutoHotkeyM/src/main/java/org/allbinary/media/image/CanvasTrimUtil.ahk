; Generated Code Do Not Modify
; package org.allbinary.media.image

class CanvasTrimUtil extends JObject {
    f_logUtil := JNull
    f_stringUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CanvasTrimUtil")
            return
        CanvasTrimUtil.f_instance := CanvasTrimUtil().jinit_CanvasTrimUtil_0()
    }

    initFields_CanvasTrimUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
    }

    jinit_CanvasTrimUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CanvasTrimUtil()
        return this
    }
    static getInstance_0() {
        return CanvasTrimUtil.f_instance
    }
    process_6(l_imageProcessorInput, l_cutCanvasFromLeftReduction, l_cutCanvasFromTopReduction, l_cutCanvasFromRightReduction, l_cutCanvasFromBottomReduction, l_visitor) {
        l_bufferedImageArray := l_imageProcessorInput.getBufferedImageArray_0()
        l_subBufferedImageArray := JR.newArray(l_bufferedImageArray.Length, JNull)
        l_size := l_bufferedImageArray.Length
        l_bufferedImage := JNull
        l_index := 0
        jforN67716 := true
        while ((jforN67716 ? (jforN67716 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_bufferedImage := l_bufferedImageArray[l_index + 1]
            l_subBufferedImageArray[l_index + 1] := l_bufferedImage.getSubimage_4(l_cutCanvasFromLeftReduction, l_cutCanvasFromTopReduction, ((l_bufferedImage.getWidth_0() - l_cutCanvasFromLeftReduction) - l_cutCanvasFromRightReduction), ((l_bufferedImage.getHeight_0() - l_cutCanvasFromTopReduction) - l_cutCanvasFromBottomReduction))
            l_visitor.visit_3(l_subBufferedImageArray[l_index + 1], this.f_stringUtil.f_EMPTY_STRING, l_index)
        }
    }
}


