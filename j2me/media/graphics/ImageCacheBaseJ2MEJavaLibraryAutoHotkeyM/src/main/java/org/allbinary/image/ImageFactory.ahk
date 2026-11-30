; Generated Code Do Not Modify
; package org.allbinary.image

class ImageFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageFactory")
            return
        ImageFactory.f_instance := ImageFactory().jinit_ImageFactory_0()
    }

    initFields_ImageFactory() {
    }

    jinit_ImageFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ImageFactory()
        return this
    }
    static getInstance_0() {
        return ImageFactory.f_instance
    }
    createImageUrl_1(l_url) {
        return Image.createImage_1(l_url)
    }
    createImage_3(l_caller, l_width, l_height) {
        return MIDPUtil.getInstance_0().createImageWH_2(l_width, l_height)
    }
    createImageFromInputStream_2(l_key, l_inputStream) {
        l_image := MIDPUtil.getInstance_0().createImageFromInputStream_1(l_inputStream)
        return l_image
    }
    createImageFromInputStream_1(l_inputStream) {
        return MIDPUtil.getInstance_0().createImageFromInputStream_1(l_inputStream)
    }
}


