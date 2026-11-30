; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageStrings extends JObject {
    f_PNG := JNull
    f_PNG_EXTENSION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageStrings")
            return
        ImageStrings.f_instance := ImageStrings().jinit_ImageStrings_0()
    }

    initFields_ImageStrings() {
        this.f_PNG := "PNG"
        this.f_PNG_EXTENSION := ".png"
    }

    jinit_ImageStrings_0() {
        this.jinit_JObject_0()
        this.initFields_ImageStrings()
        return this
    }
    static getInstance_0() {
        return ImageStrings.f_instance
    }
}


