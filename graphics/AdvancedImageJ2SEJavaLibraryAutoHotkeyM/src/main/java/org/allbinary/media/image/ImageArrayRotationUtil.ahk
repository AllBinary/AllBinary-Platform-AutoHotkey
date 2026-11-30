; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageArrayRotationUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_TOTAL_ANGLE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageArrayRotationUtil")
            return
        ImageArrayRotationUtil.f_instance := ImageArrayRotationUtil().jinit_ImageArrayRotationUtil_0()
    }

    initFields_ImageArrayRotationUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_TOTAL_ANGLE := "totalAngle: "
    }

    jinit_ImageArrayRotationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageArrayRotationUtil()
        return this
    }
    static getInstance_0() {
        return ImageArrayRotationUtil.f_instance
    }
    process_3(l_imageProcessorInput, l_input, l_visitor) {
        l_totalAngle := JNull
        if ((JR.eq(l_input, this.f_commonStrings.f_UP))) {
            l_totalAngle := JInteger.valueOf_1(JR.i32(-(90)))
        } else if ((JR.eq(l_input, this.f_commonStrings.f_DOWN))) {
            l_totalAngle := JInteger.valueOf_1(90)
        } else {
            l_totalAngle := JInteger.valueOf_1(l_input)
        }
        l_generatedBufferedImage := JNull
        l_bufferedImageArray := l_imageProcessorInput.getBufferedImageArray_0()
        l_index := 0
        jforN68481 := true
        while ((jforN68481 ? (jforN68481 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageArray.Length))) {
            this.f_logUtil.putF_3((this.f_TOTAL_ANGLE . JR.str(l_totalAngle)), this, this.f_commonStrings.f_RUN)
            l_generatedBufferedImage := ImageJ2SERotationUtil.getInstance_0().getRotatedImage_2(l_bufferedImageArray[l_index + 1], l_totalAngle.intValue_0())
            l_visitor.visit_3(l_generatedBufferedImage, l_input, l_index)
        }
    }
}


