; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLESImageTranslate extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLESImageTranslate")
            return
        OpenGLESImageTranslate.f_instance := OpenGLESImageTranslate().jinit_OpenGLESImageTranslate_0()
    }

    initFields_OpenGLESImageTranslate() {
    }

    jinit_OpenGLESImageTranslate_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLESImageTranslate()
        return this
    }
    static getInstance_0() {
        return OpenGLESImageTranslate.f_instance
    }
    translate_4(l_gl, l_openGLESImage, l_x, l_y) {
        l_openGLESImage.f_imageProcessor.translate_3(l_gl, l_x, l_y)
    }
    translate2_2(l_gl, l_openGLESImage) {
    }
}


