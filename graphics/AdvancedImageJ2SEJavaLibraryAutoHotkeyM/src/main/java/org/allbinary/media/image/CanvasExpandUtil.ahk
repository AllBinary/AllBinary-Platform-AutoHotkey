; Generated Code Do Not Modify
; package org.allbinary.media.image

class CanvasExpandUtil extends JObject {
    f_logUtil := JNull
    f_stringUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CanvasExpandUtil")
            return
        CanvasExpandUtil.f_instance := CanvasExpandUtil().jinit_CanvasExpandUtil_0()
    }

    initFields_CanvasExpandUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
    }

    jinit_CanvasExpandUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CanvasExpandUtil()
        return this
    }
    static getInstance_0() {
        return CanvasExpandUtil.f_instance
    }
    process_4(l_imageProcessorInput, l_increaseX, l_increaseY, l_visitor) {
        l_imageUtil := ImageUtil.getInstance_0()
        l_bufferedImageArray := l_imageProcessorInput.getBufferedImageArray_0()
        l_subBufferedImageArray := JR.newArray(l_bufferedImageArray.Length, JNull)
        l_size := l_bufferedImageArray.Length
        l_bufferedImage := JNull
        l_index := 0
        jforN69669 := true
        while ((jforN69669 ? (jforN69669 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_bufferedImage := l_bufferedImageArray[l_index + 1]
            l_subBufferedImageArray[l_index + 1] := l_imageUtil.createBufferedImage_4(l_bufferedImage, JR.i32(l_bufferedImage.getWidth_0() + l_increaseX), JR.i32(l_bufferedImage.getHeight_0() + l_increaseY), false)
            l_visitor.visit_3(l_subBufferedImageArray[l_index + 1], this.f_stringUtil.f_EMPTY_STRING, l_index)
        }
    }
}


