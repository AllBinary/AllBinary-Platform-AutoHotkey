; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageJ2SEUtil extends JObject {
    f_TRANSPARENT_COLOR := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageJ2SEUtil")
            return
        ImageJ2SEUtil.f_instance := ImageJ2SEUtil().jinit_ImageJ2SEUtil_0()
    }

    initFields_ImageJ2SEUtil() {
        this.f_TRANSPARENT_COLOR := Color().jinit_Color_4(0, 0, 0, 0)
    }

    jinit_ImageJ2SEUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageJ2SEUtil()
        return this
    }
    static getInstance_0() {
        return ImageJ2SEUtil.f_instance
    }
}


