; Generated Code Do Not Modify
; package org.allbinary.image.opengles

class ModifierOpenGLESImageProcessor extends OpenGLESImageProcessor {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "ModifierOpenGLESImageProcessor")
            return
        ModifierOpenGLESImageProcessor.f_instanceC := ModifierOpenGLESImageProcessor().jinit_ModifierOpenGLESImageProcessor_0()
    }

    initFields_ModifierOpenGLESImageProcessor() {
    }

    jinit_ModifierOpenGLESImageProcessor_0() {
        this.jinit_OpenGLESImageProcessor_0()
        this.initFields_ModifierOpenGLESImageProcessor()
        return this
    }
    static getInstance_0() {
        return ModifierOpenGLESImageProcessor.f_instanceC
    }
    colorMask_5(l_gl, l_red, l_green, l_blue, l_alpha) {
        l_gl.glColor4f_4(l_red, l_green, l_blue, l_alpha)
    }
}


