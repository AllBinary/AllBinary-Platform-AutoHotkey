; Generated Code Do Not Modify
; package javax.microedition.lcdui

class NullImage extends JObject {
    static f_NULL_IMAGE_ARRAY := JNull
    static f_NULL_IMAGE := JNull

    static __New() {
        if (this.Prototype.__Class != "NullImage")
            return
        NullImage.f_NULL_IMAGE_ARRAY := JR.newArray(0, JNull)
        NullImage.f_NULL_IMAGE := Image().jinit_Image_0()
    }

    initFields_NullImage() {
    }

    jinit_NullImage_0() {
        this.jinit_JObject_0()
        this.initFields_NullImage()
        return this
    }
}


