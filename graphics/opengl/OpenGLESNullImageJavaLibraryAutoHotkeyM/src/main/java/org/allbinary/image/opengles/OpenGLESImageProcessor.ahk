; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class OpenGLESImageProcessor extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OpenGLESImageProcessor")
            return
        OpenGLESImageProcessor.f_instance := OpenGLESImageProcessor().jinit_OpenGLESImageProcessor_0()
    }

    initFields_OpenGLESImageProcessor() {
    }

    jinit_OpenGLESImageProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_OpenGLESImageProcessor()
        return this
    }
    static getInstance_0() {
        return OpenGLESImageProcessor.f_instance
    }
    translate_3(l_gl, l_translateX, l_translateY) {
    }
    rotate_2(l_gl, l_angle) {
    }
    scale_3(l_gl, l_scaleX, l_scaleY) {
    }
    colorMask_5(l_gl, l_red, l_green, l_blue, l_alpha) {
    }
}


