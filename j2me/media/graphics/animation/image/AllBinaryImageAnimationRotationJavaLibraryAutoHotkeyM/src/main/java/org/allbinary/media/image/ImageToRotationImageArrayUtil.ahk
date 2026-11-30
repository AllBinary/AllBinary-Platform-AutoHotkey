; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageToRotationImageArrayUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageToRotationImageArrayUtil")
            return
        ImageToRotationImageArrayUtil.f_instance := ImageToRotationImageArrayUtil().jinit_ImageToRotationImageArrayUtil_0()
    }

    initFields_ImageToRotationImageArrayUtil() {
    }
    static getInstance_0() {
        return ImageToRotationImageArrayUtil.f_instance
    }
    jinit_ImageToRotationImageArrayUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageToRotationImageArrayUtil()
        return this
    }
    generate_3(l_image, l_angleIncrement, l_totalAngle) {
        l_imageRotationUtil := ImageRotationUtil.getInstance_0()
        l_totalFrames := JR.idiv(l_totalAngle, l_angleIncrement)
        l_imageArray := JR.newArray(l_totalFrames, JNull)
        l_imageArray[1] := l_image
        l_index := 1
        jforN70821 := true
        while ((jforN70821 ? (jforN70821 := false, true) : (l_index++, true)) && ((l_index < l_totalFrames))) {
            l_imageArray[l_index + 1] := l_imageRotationUtil.createRotatedImage_2(l_image, JR.i32(l_index * l_angleIncrement))
        }
        return l_imageArray
    }
}


