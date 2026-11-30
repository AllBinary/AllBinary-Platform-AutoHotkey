; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageRotationUtil extends JObject {
    f_anchor := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageRotationUtil")
            return
        ImageRotationUtil.f_instance := ImageRotationUtil().jinit_ImageRotationUtil_0()
    }

    initFields_ImageRotationUtil() {
        this.f_anchor := Anchor.f_TOP_LEFT
    }
    static getInstance_0() {
        return ImageRotationUtil.f_instance
    }
    jinit_ImageRotationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageRotationUtil()
        return this
    }
    createRotatedImage_2(l_originalImage, l_rotationInDegrees) {
        return l_originalImage
    }
}


