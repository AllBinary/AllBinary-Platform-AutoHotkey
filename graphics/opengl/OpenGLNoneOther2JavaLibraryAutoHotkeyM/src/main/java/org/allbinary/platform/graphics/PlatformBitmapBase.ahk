; Generated Code Do Not Modify
; package org.allbinary.platform.graphics

class PlatformBitmapBase extends JObject {
    f_alpha := 0
    f_basicColor := JNull
    static f_NULL_PLATFORM_BITMAP_BASE := JNull

    static __New() {
        if (this.Prototype.__Class != "PlatformBitmapBase")
            return
        PlatformBitmapBase.f_NULL_PLATFORM_BITMAP_BASE := PlatformBitmapBase().jinit_PlatformBitmapBase_0()
    }

    initFields_PlatformBitmapBase() {
        this.f_alpha := 255
        this.f_basicColor := BasicColorFactory.getInstance_0().f_NULL_COLOR
    }

    jinit_PlatformBitmapBase_0() {
        this.jinit_JObject_0()
        this.initFields_PlatformBitmapBase()
        return this
    }
    getWidth_0() {
        return 0
    }
    getHeight_0() {
        return 0
    }
    getImage_0() {
        return NullImage.f_NULL_IMAGE
    }
}


