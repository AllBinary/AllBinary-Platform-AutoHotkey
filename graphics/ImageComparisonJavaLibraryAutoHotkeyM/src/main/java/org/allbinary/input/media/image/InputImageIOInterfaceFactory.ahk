; Generated Code Do Not Modify
; package org.allbinary.input.media.image

class InputImageIOInterfaceFactory extends JObject {

    initFields_InputImageIOInterfaceFactory() {
    }
    jinit_InputImageIOInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InputImageIOInterfaceFactory()
        return this
    }
    static getInstance_1(l_imageType) {
        if ((JR.eq(l_imageType, InputImageType.f_CAPTURE))) {
            return CapturedImageInputOutput().jinit_CapturedImageInputOutput_0()
        } else if ((JR.eq(l_imageType, InputImageType.f_COMPARISON))) {
            return ComparisonImageInputOutput().jinit_ComparisonImageInputOutput_0()
        } else if ((JR.eq(l_imageType, InputImageType.f_MOTION))) {
            return MotionRectanglesImageInputOutput().jinit_MotionRectanglesImageInputOutput_0()
        } else {
            throw JR.throwable(Exception().jinit_Exception_1(("No ImageIOInterface for: " . l_imageType.toString_0())))
        }
    }
}


